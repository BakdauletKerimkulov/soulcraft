import 'package:freezed_annotation/freezed_annotation.dart';

import '../../tasks/domain/task_category.dart';

part 'habit_progress.freezed.dart';
part 'habit_progress.g.dart';

enum HabitStatus {
  active,
  completed,
}

/// Per-user habit progress.
///
/// Firestore path: `/users/{uid}/habits/{habitId}`
@freezed
abstract class HabitProgress with _$HabitProgress {
  const factory HabitProgress({
    /// Reference to task catalog id (e.g. 'habit_meditation').
    required String taskId,

    /// Display title.
    required String title,

    /// Emoji icon for display.
    String? icon,

    required TaskCategory category,

    @Default(HabitStatus.active) HabitStatus status,

    @Default(0) int currentStreak,
    @Default(0) int bestStreak,

    /// Target days for the habit (e.g. 21).
    required int target,

    /// Total completed days (may differ from streak if days were skipped).
    @Default(0) int completedDays,

    /// Last date the habit was marked done ("2026-04-12").
    String? lastDoneDate,

    DateTime? createdAt,
  }) = _HabitProgress;

  factory HabitProgress.fromJson(Map<String, dynamic> json) =>
      _$HabitProgressFromJson(json);
}
