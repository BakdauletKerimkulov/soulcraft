import 'dart:math';

import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

enum PostureStatus { good, fair, bad }

enum FramingIssue { none, noBody, raisePhone, lowerPhone, moveCloser, turnSideways }

/// Result of a single CVA-based posture analysis frame.
class PostureResult {
  const PostureResult({
    required this.status,
    required this.angle,
    required this.message,
  });

  final PostureStatus status;

  /// Craniovertebral angle in degrees. Higher = better posture.
  final double angle;

  final String message;
}

/// Stateful posture analyzer based on Craniovertebral Angle (CVA).
///
/// Requires the user to stand **sideways** to the camera.
/// Uses exponential smoothing, hysteresis, and frame-stability
/// to produce jitter-free classifications.
class PostureAnalyzer {
  // ── Thresholds ──
  static const double _minLikelihood = 0.7;
  static const double _angleSmoothingAlpha = 0.1;

  static const double _cvaGood = 64.0;
  static const double _cvaFair = 54.0;

  static const double _headTiltPenaltyThreshold = 20.0;
  static const double _headTiltPenaltyScale = 0.5;

  static const double _hysteresis = 4.0;
  static const int _stableFramesRequired = 5;

  // ── Smoothing state ──
  final Map<PoseLandmarkType, PoseLandmark> _smoothedLandmarks = {};
  double? _smoothedAngle;
  PostureStatus? _lastStatus;
  PostureStatus? _pendingStatus;
  int _pendingFrames = 0;

  // Side selection stability
  PoseLandmarkType? _chosenEar;
  PoseLandmarkType? _chosenShoulder;
  int _sideStableFrames = 0;
  static const int _sideReEvalInterval = 15;

  /// Framing ratio: if shoulder distance / ear-to-shoulder vertical span
  /// exceeds this, the person is facing the camera (not sideways).
  static const double _maxShoulderRatio = 0.8;

  void reset() {
    _smoothedLandmarks.clear();
    _smoothedAngle = null;
    _lastStatus = null;
    _pendingStatus = null;
    _pendingFrames = 0;
    _chosenEar = null;
    _chosenShoulder = null;
    _sideStableFrames = 0;
  }

  /// Main entry point. Returns a framing issue or a posture result.
  ({FramingIssue framing, PostureResult? result}) process(Pose pose) {
    _smoothLandmarks(pose);

    _sideStableFrames++;
    if (_sideStableFrames >= _sideReEvalInterval) {
      _sideStableFrames = 0;
      _chosenEar = null;
      _chosenShoulder = null;
    }

    final framing = _checkFraming();
    if (framing != FramingIssue.none) {
      return (framing: framing, result: null);
    }

    final result = _analyze();
    return (framing: FramingIssue.none, result: result);
  }

  // ── Landmark smoothing (EMA) ──

  void _smoothLandmarks(Pose pose) {
    const a = 0.15;
    for (final entry in pose.landmarks.entries) {
      final lm = entry.value;
      if (lm.likelihood < 0.5) continue;

      final prev = _smoothedLandmarks[entry.key];
      if (prev == null) {
        _smoothedLandmarks[entry.key] = lm;
      } else {
        _smoothedLandmarks[entry.key] = PoseLandmark(
          type: entry.key,
          x: a * lm.x + (1 - a) * prev.x,
          y: a * lm.y + (1 - a) * prev.y,
          z: a * lm.z + (1 - a) * prev.z,
          likelihood: lm.likelihood,
        );
      }
    }
  }

  // ── Framing validation ──

  FramingIssue _checkFraming() {
    final ear = _bestEar();
    final shoulder = _bestShoulder();
    final nose = _smoothedLandmarks[PoseLandmarkType.nose];
    final noseVisible = nose != null && nose.likelihood >= _minLikelihood;

    if (ear == null && shoulder == null) return FramingIssue.noBody;
    if (ear == null || !noseVisible) return FramingIssue.raisePhone;
    if (shoulder == null) return FramingIssue.lowerPhone;

    // Check if person is facing camera instead of standing sideways.
    final ls = _smoothedLandmarks[PoseLandmarkType.leftShoulder];
    final rs = _smoothedLandmarks[PoseLandmarkType.rightShoulder];
    if (ls != null &&
        rs != null &&
        ls.likelihood >= _minLikelihood &&
        rs.likelihood >= _minLikelihood) {
      final shoulderDx = (ls.x - rs.x).abs();
      final verticalSpan = (shoulder.y - ear.y).abs();
      if (verticalSpan > 0 && shoulderDx / verticalSpan > _maxShoulderRatio) {
        return FramingIssue.turnSideways;
      }
    }

    return FramingIssue.none;
  }

  // ── CVA analysis ──

  PostureResult? _analyze() {
    final ear = _bestEar();
    final shoulder = _bestShoulder();
    final nose = _smoothedLandmarks[PoseLandmarkType.nose];

    if (ear == null || shoulder == null) return null;
    if (nose == null || nose.likelihood < _minLikelihood) return null;

    var rawAngle = _craniovertebralAngle(ear, shoulder);

    // Head-tilt penalty: if nose is significantly below ear.
    final headTilt = _headTiltAngle(nose, ear);
    if (headTilt > _headTiltPenaltyThreshold) {
      rawAngle -= (headTilt - _headTiltPenaltyThreshold) * _headTiltPenaltyScale;
    }
    rawAngle = rawAngle.clamp(0, 90).toDouble();

    _smoothedAngle = _smoothedAngle == null
        ? rawAngle
        : _angleSmoothingAlpha * rawAngle +
            (1 - _angleSmoothingAlpha) * _smoothedAngle!;

    return _classify(_smoothedAngle!);
  }

  /// CVA: angle between horizontal and shoulder→ear line.
  double _craniovertebralAngle(PoseLandmark ear, PoseLandmark shoulder) {
    final dx = (ear.x - shoulder.x).abs();
    final dy = shoulder.y - ear.y;
    return atan2(dy, dx) * 180 / pi;
  }

  /// How much the nose is below the ear (head drooping).
  double _headTiltAngle(PoseLandmark nose, PoseLandmark ear) {
    final dx = (nose.x - ear.x).abs();
    final dy = nose.y - ear.y;
    if (dx == 0 && dy <= 0) return 0;
    return (atan2(dy, dx) * 180 / pi).clamp(0, 90).toDouble();
  }

  // ── Classification with hysteresis + stability ──

  PostureResult _classify(double angle) {
    final effectiveGood = (_lastStatus == PostureStatus.good)
        ? _cvaGood - _hysteresis
        : _cvaGood + _hysteresis;
    final effectiveFair = (_lastStatus == PostureStatus.bad)
        ? _cvaFair + _hysteresis
        : _cvaFair - _hysteresis;

    final status = switch (angle) {
      _ when angle >= effectiveGood => PostureStatus.good,
      _ when angle >= effectiveFair => PostureStatus.fair,
      _ => PostureStatus.bad,
    };

    // Require N consecutive frames to confirm status change.
    if (status != _lastStatus) {
      if (status == _pendingStatus) {
        _pendingFrames++;
      } else {
        _pendingStatus = status;
        _pendingFrames = 1;
      }
      if (_pendingFrames >= _stableFramesRequired) {
        _lastStatus = status;
        _pendingStatus = null;
        _pendingFrames = 0;
      }
    } else {
      _pendingStatus = null;
      _pendingFrames = 0;
    }

    final stableStatus = _lastStatus ?? status;
    final message = switch (stableStatus) {
      PostureStatus.good => 'Осанка хорошая',
      PostureStatus.fair => 'Голова наклонена вперёд',
      PostureStatus.bad => 'Сильный наклон головы',
    };

    return PostureResult(status: stableStatus, angle: angle, message: message);
  }

  // ── Side-stable landmark selection ──

  PoseLandmark? _stableLandmark(
    PoseLandmarkType left,
    PoseLandmarkType right,
    PoseLandmarkType? Function() getChosen,
    void Function(PoseLandmarkType?) setChosen,
  ) {
    final l = _smoothedLandmarks[left];
    final r = _smoothedLandmarks[right];
    if (l == null && r == null) return null;

    final chosen = getChosen();
    if (chosen != null) {
      final lm = _smoothedLandmarks[chosen];
      if (lm != null && lm.likelihood >= _minLikelihood) return lm;
    }

    if (l == null) {
      if (r!.likelihood >= _minLikelihood) {
        setChosen(right);
        return r;
      }
      return null;
    }
    if (r == null) {
      if (l.likelihood >= _minLikelihood) {
        setChosen(left);
        return l;
      }
      return null;
    }

    final best = l.likelihood >= r.likelihood ? l : r;
    if (best.likelihood >= _minLikelihood) {
      setChosen(best.type);
      return best;
    }
    return null;
  }

  PoseLandmark? _bestEar() => _stableLandmark(
        PoseLandmarkType.leftEar,
        PoseLandmarkType.rightEar,
        () => _chosenEar,
        (v) => _chosenEar = v,
      );

  PoseLandmark? _bestShoulder() => _stableLandmark(
        PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder,
        () => _chosenShoulder,
        (v) => _chosenShoulder = v,
      );
}
