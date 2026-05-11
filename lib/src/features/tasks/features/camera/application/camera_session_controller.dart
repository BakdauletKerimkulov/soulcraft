import 'dart:async';
import 'dart:io' show Platform;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/logging/app_logger.dart';
import '../domain/camera_image_converter.dart';
import '../domain/posture_analyzer.dart';
import '../domain/voice_guide.dart';
import 'camera_session_config.dart';
import 'camera_session_state.dart';

part 'camera_session_controller.g.dart';

final _log = AppLogger('CameraSession');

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
  final PostureAnalyzer _analyzer = PostureAnalyzer();
  VoiceGuide? _voiceGuide;

  Timer? _holdTimer;
  bool _processing = false;
  bool _disposed = false;
  bool _paused = false;
  bool _initialized = false;
  int _consecutiveErrors = 0;
  final Stopwatch _frameClock = Stopwatch()..start();
  int _lastFrameMs = 0;

  Completer<CameraSessionOutcome>? _outcome;

  @override
  CameraSessionState build() {
    ref.onDispose(_cleanup);
    return const CameraSessionState();
  }

  Future<CameraSessionOutcome> get done =>
      (_outcome ??= Completer<CameraSessionOutcome>()).future;

  // ── Lifecycle ──

  Future<void> start(CameraSessionConfig config) async {
    if (_camera != null || _outcome?.isCompleted == true) {
      await _cleanup();
      _disposed = false;
      _initialized = false;
      _analyzer.reset();
      state = const CameraSessionState();
    }
    _config = config;
    _outcome = Completer<CameraSessionOutcome>();

    if (kIsWeb) {
      state = state.copyWith(status: CameraSessionStatus.failed);
      _outcome!.complete(CameraSessionOutcome.failed);
      return;
    }

    // Init voice guide
    if (config.enableVoiceGuide) {
      _voiceGuide = VoiceGuide();
      await _voiceGuide!.init();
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
      _initialized = true;

      state = state.copyWith(status: CameraSessionStatus.detecting);
      if (!_paused) {
        await _camera!.startImageStream(_onFrame);
      }
    } on CameraException catch (e) {
      _log.error('init failed — ${e.code}', error: e);
      if (e.code == 'CameraAccessDenied' ||
          e.code == 'CameraAccessDeniedWithoutPrompt') {
        _fail(CameraSessionStatus.permissionDenied);
      } else {
        _fail(CameraSessionStatus.failed);
      }
    } catch (e, st) {
      _log.error('unexpected error', error: e, stackTrace: st);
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
    } catch (_) { /* stream may already be stopped */ }
  }

  Future<void> resume() async {
    if (!_paused || _camera == null || _disposed) return;
    _paused = false;
    if (!_initialized) return;
    try {
      await _camera!.startImageStream(_onFrame);
    } catch (e) {
      _log.warning('resume failed', error: e);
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
    _analyzer.reset();
    state = state.copyWith(
      status: CameraSessionStatus.detecting,
      retryCount: next,
      holdSeconds: 0,
      clearPosture: true,
      framingIssue: FramingIssue.none,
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
        _voiceGuide?.speakFraming(FramingIssue.noBody);
        state = state.copyWith(
          status: CameraSessionStatus.detecting,
          framingIssue: FramingIssue.noBody,
          clearPosture: true,
          holdSeconds: 0,
        );
        return;
      }

      final (:framing, :result) = _analyzer.process(poses.first);

      if (framing != FramingIssue.none) {
        _holdTimer?.cancel();
        _voiceGuide?.speakFraming(framing);
        state = state.copyWith(
          status: CameraSessionStatus.detecting,
          framingIssue: framing,
          clearPosture: true,
          holdSeconds: 0,
        );
        return;
      }

      if (result == null) return;

      _voiceGuide?.speakPosture(result);

      if (result.status == PostureStatus.good) {
        if (state.status != CameraSessionStatus.holding) {
          _startHoldTimer();
          state = state.copyWith(
            status: CameraSessionStatus.holding,
            postureResult: result,
            framingIssue: FramingIssue.none,
            holdSeconds: 0,
          );
        } else {
          state = state.copyWith(
            postureResult: result,
            framingIssue: FramingIssue.none,
          );
        }
      } else {
        _holdTimer?.cancel();
        state = state.copyWith(
          status: CameraSessionStatus.detecting,
          postureResult: result,
          framingIssue: FramingIssue.none,
          holdSeconds: 0,
        );
      }
    } catch (e, st) {
      _consecutiveErrors++;
      _log.warning('frame error ($_consecutiveErrors)', error: e, stackTrace: st);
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

    await _voiceGuide?.dispose();
    _voiceGuide = null;

    final cam = _camera;
    _camera = null;
    if (cam != null) {
      try {
        if (cam.value.isStreamingImages) await cam.stopImageStream();
        await cam.dispose();
      } catch (_) { /* camera may already be disposed */ }
    }
    try {
      await _detector.close();
    } catch (_) { /* detector may already be closed */ }

    if (!(_outcome?.isCompleted ?? true)) {
      _outcome!.complete(CameraSessionOutcome.cancelled);
    }
  }
}
