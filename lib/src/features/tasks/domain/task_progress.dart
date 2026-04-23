import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_progress.freezed.dart';
part 'task_progress.g.dart';

/// Per-user, per-day task progress.
///
/// Firestore path: `/users/{uid}/taskProgress/{date_taskId}`
@freezed
abstract class DailyTaskProgress with _$DailyTaskProgress {
  const factory DailyTaskProgress({
    /// Reference to task catalog id.
    required String taskId,

    /// Date string "2026-04-12".
    required String date,

    @Default(false) bool completed,
    DateTime? completedAt,

    /// Answers collected during verification session.
    @Default({}) Map<String, String> checkpointAnswers,

    /// Confidence score from verification (0.0–1.0).
    double? confidenceScore,
  }) = _DailyTaskProgress;

  factory DailyTaskProgress.fromJson(Map<String, dynamic> json) =>
      _$DailyTaskProgressFromJson(json);
}
