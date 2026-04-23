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
    feedback: 'Встань так, чтобы камера видела голову и плечи',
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

  PostureAnalysis analyze(Pose pose) {
    final landmarks = pose.landmarks;
    final nose = landmarks[PoseLandmarkType.nose];
    final leftShoulder = landmarks[PoseLandmarkType.leftShoulder];
    final rightShoulder = landmarks[PoseLandmarkType.rightShoulder];
    final leftEar = landmarks[PoseLandmarkType.leftEar];
    final rightEar = landmarks[PoseLandmarkType.rightEar];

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

    // Check 1: Head not drooping (normalized).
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

    // Check 2: Shoulders level.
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

    // Check 3: Head centered between shoulders.
    final shoulderMidX = (leftShoulder.x + rightShoulder.x) / 2;
    final headCenterRatio = (nose.x - shoulderMidX).abs() / shoulderWidth;
    if (headCenterRatio < 0.15) {
      totalScore += 1.0;
    } else if (headCenterRatio < 0.3) {
      totalScore += 0.6;
    } else {
      totalScore += 0.2;
      issues.add('Держи голову прямо');
    }
    checks++;

    // Check 4: Ears level (optional).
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
      >= 0.8 => 'Отличная осанка! Удерживай',
      >= 0.5 =>
        issues.isNotEmpty ? issues.first : 'Почти! Выпрямись чуть больше',
      _ =>
        issues.isNotEmpty ? issues.first : 'Выпрями спину и подними голову',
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
