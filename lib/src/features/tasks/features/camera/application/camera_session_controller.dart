import 'dart:async';
import 'dart:io' show Platform;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/camera_image_converter.dart';
import '../domain/posture_score.dart';
import 'camera_session_state.dart';

part 'camera_session_controller.g.dart';

@immutable
class CameraSessionConfig {
  const CameraSessionConfig({
    this.holdDurationSeconds = 5,
    this.scoreThreshold = 0.6,
    this.maxRetries = 3,
    this.frameInterval = const Duration(milliseconds: 250),
    this.smoothingAlpha = 0.3,
    this.consecutiveErrorLimit = 10,
  });

  final int holdDurationSeconds;
  final double scoreThreshold;
  final int maxRetries;
  final Duration frameInterval;
  final double smoothingAlpha;
  final int consecutiveErrorLimit;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CameraSessionConfig &&
          other.holdDurationSeconds == holdDurationSeconds &&
          other.scoreThreshold == scoreThreshold &&
          other.maxRetries == maxRetries;

  @override
  int get hashCode =>
      Object.hash(holdDurationSeconds, scoreThreshold, maxRetries);
}

enum CameraSessionOutcome { success, failed, cancelled }

@riverpod
class CameraSessionController extends _$CameraSessionController {
  CameraController? _camera;
  CameraController? get camera => _camera;

  late CameraSessionConfig _config;
  CameraDescription? _description;
  CameraImageConverter? _converter;
  final DeviceOrientation _deviceOrientation = DeviceOrientation.portraitUp;

  final PoseDetector _detector = PoseDetector(
    options: PoseDetectorOptions(mode: PoseDetectionMode.stream),
  );
  final PostureScoreCalculator _calc = const PostureScoreCalculator();

  Timer? _holdTimer;
  bool _processing = false;
  bool _disposed = false;
  bool _paused = false;
  int _consecutiveErrors = 0;
  final Stopwatch _frameClock = Stopwatch()..start();
  int _lastFrameMs = 0;

  Completer<CameraSessionOutcome>? _outcome;

  @override
  CameraSessionState build() {
    ref.onDispose(_cleanup);
    final link = ref.keepAlive();
    ref.onDispose(link.close);
    return const CameraSessionState();
  }

  Future<CameraSessionOutcome> get done =>
      (_outcome ??= Completer<CameraSessionOutcome>()).future;

  // ── Lifecycle ──

  Future<void> start(CameraSessionConfig config) async {
    if (_disposed || _camera != null) return;
    _config = config;
    _outcome ??= Completer<CameraSessionOutcome>();

    // Camera + ML Kit not supported on Web.
    if (kIsWeb) {
      state = state.copyWith(status: CameraSessionStatus.failed);
      _outcome!.complete(CameraSessionOutcome.failed);
      return;
    }

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        _fail(CameraSessionStatus.permissionDenied);
        return;
      }
      _description = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );
      _converter = CameraImageConverter(_description!);

      _camera = CameraController(
        _description!,
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: Platform.isIOS
            ? ImageFormatGroup.bgra8888
            : ImageFormatGroup.yuv420,
      );
      await _camera!.initialize();
      if (_disposed) return;

      state = state.copyWith(status: CameraSessionStatus.detecting);
      await _camera!.startImageStream(_onFrame);
    } on CameraException catch (e) {
      debugPrint('CameraSession: init failed — ${e.code}');
      if (e.code == 'CameraAccessDenied' ||
          e.code == 'CameraAccessDeniedWithoutPrompt') {
        _fail(CameraSessionStatus.permissionDenied);
      } else {
        _fail(CameraSessionStatus.failed);
      }
    } catch (e, st) {
      debugPrint('CameraSession: unexpected error — $e\n$st');
      _fail(CameraSessionStatus.failed);
    }
  }

  Future<void> pause() async {
    if (_paused || _camera == null) return;
    _paused = true;
    _holdTimer?.cancel();
    try {
      if (_camera!.value.isStreamingImages) {
        await _camera!.stopImageStream();
      }
    } catch (_) {}
  }

  Future<void> resume() async {
    if (!_paused || _camera == null || _disposed) return;
    _paused = false;
    try {
      await _camera!.startImageStream(_onFrame);
    } catch (e) {
      debugPrint('CameraSession: resume failed — $e');
      _fail(CameraSessionStatus.failed);
    }
  }

  void retry() {
    if (_disposed) return;
    final next = state.retryCount + 1;
    _holdTimer?.cancel();
    if (next >= _config.maxRetries) {
      _fail(CameraSessionStatus.failed);
      return;
    }
    state = state.copyWith(
      status: CameraSessionStatus.detecting,
      retryCount: next,
      holdSeconds: 0,
      smoothedScore: 0,
    );
  }

  void cancel() {
    if (_outcome?.isCompleted ?? true) return;
    _outcome!.complete(CameraSessionOutcome.cancelled);
  }

  // ── Frame pipeline ──

  Future<void> _onFrame(CameraImage image) async {
    if (_processing || _disposed || _paused) return;
    if (state.status == CameraSessionStatus.success ||
        state.status == CameraSessionStatus.failed) {
      return;
    }

    final now = _frameClock.elapsedMilliseconds;
    if (now - _lastFrameMs < _config.frameInterval.inMilliseconds) return;
    _lastFrameMs = now;
    _processing = true;

    try {
      final input = _converter?.toInputImage(image, _deviceOrientation);
      if (input == null) return;

      final poses = await _detector.processImage(input);
      if (_disposed) return;
      _consecutiveErrors = 0;

      if (poses.isEmpty) {
        _holdTimer?.cancel();
        state = state.copyWith(
          status: CameraSessionStatus.detecting,
          lastAnalysis: PostureAnalysis.notDetected,
          holdSeconds: 0,
          smoothedScore: state.smoothedScore * (1 - _config.smoothingAlpha),
        );
        return;
      }

      final analysis = _calc.analyze(poses.first);
      final smoothed = _config.smoothingAlpha * analysis.score +
          (1 - _config.smoothingAlpha) * state.smoothedScore;

      if (smoothed >= _config.scoreThreshold) {
        if (state.status != CameraSessionStatus.holding) {
          _startHoldTimer();
          state = state.copyWith(
            status: CameraSessionStatus.holding,
            lastAnalysis: analysis,
            smoothedScore: smoothed,
            holdSeconds: 0,
          );
        } else {
          state = state.copyWith(
            lastAnalysis: analysis,
            smoothedScore: smoothed,
          );
        }
      } else {
        _holdTimer?.cancel();
        state = state.copyWith(
          status: CameraSessionStatus.detecting,
          lastAnalysis: analysis,
          smoothedScore: smoothed,
          holdSeconds: 0,
        );
      }
    } catch (e, st) {
      _consecutiveErrors++;
      debugPrint('CameraSession: frame error ($_consecutiveErrors) — $e\n$st');
      if (_consecutiveErrors >= _config.consecutiveErrorLimit) {
        _fail(CameraSessionStatus.failed);
      }
    } finally {
      _processing = false;
    }
  }

  void _startHoldTimer() {
    _holdTimer?.cancel();
    int seconds = 0;
    _holdTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_disposed || state.status != CameraSessionStatus.holding) {
        _holdTimer?.cancel();
        return;
      }
      seconds++;
      if (seconds >= _config.holdDurationSeconds) {
        _holdTimer?.cancel();
        state = state.copyWith(
          status: CameraSessionStatus.success,
          holdSeconds: seconds,
        );
        if (!(_outcome?.isCompleted ?? true)) {
          _outcome!.complete(CameraSessionOutcome.success);
        }
      } else {
        state = state.copyWith(holdSeconds: seconds);
      }
    });
  }

  // ── Teardown ──

  void _fail(CameraSessionStatus status) {
    if (_disposed) return;
    _holdTimer?.cancel();
    state = state.copyWith(status: status);
    if (!(_outcome?.isCompleted ?? true)) {
      _outcome!.complete(CameraSessionOutcome.failed);
    }
  }

  Future<void> _cleanup() async {
    if (_disposed) return;
    _disposed = true;
    _holdTimer?.cancel();

    final cam = _camera;
    _camera = null;
    if (cam != null) {
      try {
        if (cam.value.isStreamingImages) await cam.stopImageStream();
        await cam.dispose();
      } catch (_) {}
    }
    try {
      await _detector.close();
    } catch (_) {}

    if (!(_outcome?.isCompleted ?? true)) {
      _outcome!.complete(CameraSessionOutcome.cancelled);
    }
  }
}
