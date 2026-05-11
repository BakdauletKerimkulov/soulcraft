import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_providers.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/domain/task_catalog.dart';
import '../data/habit_repository.dart';
import '../domain/habit_progress.dart';

part 'habits_controller.g.dart';

/// Live view of active habits, combined with the matching task template.
class ActiveHabit {
  final Task task;
  final HabitProgress progress;
  final bool doneToday;

  const ActiveHabit({
    required this.task,
    required this.progress,
    required this.doneToday,
  });
}

/// Streams the current user's active habits from Firestore via [HabitRepository],
/// transforms documents into [ActiveHabit] models, and exposes them to the UI.
@riverpod
Stream<List<ActiveHabit>> activeHabits(Ref ref) {
  final uid = ref.watch(authRepositoryProvider).currentUser?.uid;
  if (uid == null) {
    return Stream.value(const []);
  }

  final repo = ref.watch(habitRepositoryProvider);
  final today = _today();

  return repo.watchActiveHabits(uid).map((docs) {
    final result = <ActiveHabit>[];
    for (final data in docs) {
      final taskId = data['taskId'] as String?;
      if (taskId == null) continue;
      final task = findTask(taskId);
      if (task == null) continue;

      final progress = HabitProgress(
        taskId: taskId,
        title: data['title'] as String? ?? task.title,
        icon: data['icon'] as String?,
        category: task.category,
        status: HabitStatus.active,
        currentStreak: (data['currentStreak'] as num?)?.toInt() ?? 0,
        bestStreak: (data['bestStreak'] as num?)?.toInt() ?? 0,
        target: (data['target'] as num?)?.toInt() ?? task.habitTarget ?? 21,
        completedDays: (data['completedDays'] as num?)?.toInt() ?? 0,
        lastDoneDate: data['lastDoneDate'] as String?,
      );

      result.add(ActiveHabit(
        task: task,
        progress: progress,
        doneToday: progress.lastDoneDate == today,
      ));
    }
    return result;
  });
}

String _today() {
  final d = DateTime.now();
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '${d.year}-$m-$day';
}
