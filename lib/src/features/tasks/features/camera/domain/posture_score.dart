import 'package:flutter/foundation.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

/// Result of a single frame posture analysis.
@immutable
class PostureAnalysis {
  const PostureAnalysis({
    required this.score,
    required this.feedback,
    required this.personDetected,
  });

  /// 0.0 (terrible) to 1.0 (perfect).
  final double score;
  final String feedback;
  final bool personDetected;

  static const notDetected = PostureAnalysis(
    score: 0,
    feedback: 'Встань в силуэт на экране',
    personDetected: false,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostureAnalysis &&
          other.score == score &&
          other.feedback == feedback &&
          other.personDetected == personDetected;

  @override
  int get hashCode => Object.hash(score, feedback, personDetected);
}

/// Analyzes pose landmarks to compute a posture score.
///
/// All thresholds are normalized relative to shoulder width — works
/// identically regardless of camera resolution or distance from subject.
class PostureScoreCalculator {
  const PostureScoreCalculator({this.minLikelihood = 0.5});

  /// Landmarks below this confidence are treated as missing.
  final double minLikelihood;

  PostureAnalysis analyze(
    Pose pose, {
    required double imageWidth,
    required double imageHeight,
  }) {
    final landmarks = pose.landmarks;
    final nose = landmarks[PoseLandmarkType.nose];
    final leftShoulder = landmarks[PoseLandmarkType.leftShoulder];
    final rightShoulder = landmarks[PoseLandmarkType.rightShoulder];
    final leftEar = landmarks[PoseLandmarkType.leftEar];
    final rightEar = landmarks[PoseLandmarkType.rightEar];
    final leftHip = landmarks[PoseLandmarkType.leftHip];
    final rightHip = landmarks[PoseLandmarkType.rightHip];

    if (!_reliable(nose) ||
        !_reliable(leftShoulder) ||
        !_reliable(rightShoulder)) {
      return PostureAnalysis.notDetected;
    }

    final shoulderWidth = (leftShoulder!.x - rightShoulder!.x).abs();
    if (shoulderWidth < 10) return PostureAnalysis.notDetected;

    double totalScore = 0;
    int checks = 0;
    final issues = <String>[];

    // Check 1: Body centered in frame.
    final shoulderMidX = (leftShoulder.x + rightShoulder.x) / 2;
    final centerOffset = (shoulderMidX - imageWidth / 2).abs() / imageWidth;
    if (centerOffset < 0.10) {
      totalScore += 1.0;
    } else if (centerOffset < 0.20) {
      totalScore += 0.6;
      issues.add('Встань по центру силуэта');
    } else {
      totalScore += 0.2;
      issues.add('Встань по центру силуэта');
    }
    checks++;

    // Check 2: Body at right distance (scale).
    final scaleRatio = shoulderWidth / imageWidth;
    if (scaleRatio > 0.15 && scaleRatio < 0.45) {
      totalScore += 1.0;
    } else if (scaleRatio <= 0.15) {
      totalScore += 0.3;
      issues.add('Подойди ближе к камере');
    } else {
      totalScore += 0.3;
      issues.add('Отойди чуть дальше');
    }
    checks++;

    // Check 3: Hips visible (full body in frame).
    if (_reliable(leftHip) && _reliable(rightHip)) {
      totalScore += 1.0;
    } else {
      totalScore += 0.2;
      issues.add('Встань так, чтобы тело было видно полностью');
    }
    checks++;

    // Check 4: Head not drooping (normalized).
    final shoulderMidY = (leftShoulder.y + rightShoulder.y) / 2;
    final headDropRatio = (shoulderMidY - nose!.y) / shoulderWidth;
    if (headDropRatio > 0.8) {
      totalScore += 1.0;
    } else if (headDropRatio > 0.4) {
      totalScore += 0.6;
      issues.add('Подними подбородок чуть выше');
    } else {
      totalScore += 0.2;
      issues.add('Голова опущена слишком низко');
    }
    checks++;

    // Check 5: Shoulders level.
    final shoulderTiltRatio =
        (leftShoulder.y - rightShoulder.y).abs() / shoulderWidth;
    if (shoulderTiltRatio < 0.1) {
      totalScore += 1.0;
    } else if (shoulderTiltRatio < 0.22) {
      totalScore += 0.6;
      issues.add('Выровняй плечи');
    } else {
      totalScore += 0.2;
      issues.add('Плечи сильно наклонены');
    }
    checks++;

    // Check 6: Ears level (optional).
    if (_reliable(leftEar) && _reliable(rightEar)) {
      final earTiltRatio =
          (leftEar!.y - rightEar!.y).abs() / shoulderWidth;
      if (earTiltRatio < 0.08) {
        totalScore += 1.0;
      } else if (earTiltRatio < 0.15) {
        totalScore += 0.6;
        issues.add('Не наклоняй голову вбок');
      } else {
        totalScore += 0.2;
        issues.add('Голова сильно наклонена');
      }
      checks++;
    }

    final score = (totalScore / checks).clamp(0.0, 1.0);

    final feedback = switch (score) {
      >= 0.8 => 'Отлично! Удерживай позу',
      >= 0.5 =>
        issues.isNotEmpty ? issues.first : 'Почти! Подвинься в силуэт',
      _ => issues.isNotEmpty ? issues.first : 'Встань в силуэт на экране',
    };

    return PostureAnalysis(
      score: score,
      feedback: feedback,
      personDetected: true,
    );
  }

  bool _reliable(PoseLandmark? lm) =>
      lm != null && lm.likelihood >= minLikelihood;
}
