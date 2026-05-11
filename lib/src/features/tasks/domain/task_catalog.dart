import 'task.dart';
import 'task_category.dart';
import 'task_frequency.dart';
import 'task_catalog_daily.dart';
import 'task_catalog_habits.dart';

/// Combined local fallback catalog. In production, tasks come from Firestore `/tasks/`.
final taskCatalog = <Task>[...dailyTaskCatalog, ...habitTaskCatalog];

// ── Sorting ──

/// Verification type order: passive(0) → camera(1) → interaction(2) → hybrid(3).
int _typeOrder(Verification v) => switch (v) {
      PassiveVerification() => 0,
      CameraVerification() => 1,
      InteractionVerification() => 2,
      HybridVerification() => 3,
    };

/// Verification level order (descending): strict(0) → enhanced(1) → basic(2).
int _levelOrder(VerificationLevel l) => switch (l) {
      VerificationLevel.strict => 0,
      VerificationLevel.enhanced => 1,
      VerificationLevel.basic => 2,
    };

/// Sort tasks: group by verification type, then by level descending (strict first).
List<Task> _sortByDifficulty(Iterable<Task> tasks) {
  final list = tasks.toList();
  list.sort((a, b) {
    final typeCmp = _typeOrder(a.verification).compareTo(_typeOrder(b.verification));
    if (typeCmp != 0) return typeCmp;
    return _levelOrder(a.verification.level).compareTo(_levelOrder(b.verification.level));
  });
  return list;
}

/// Get tasks by frequency, sorted by type → level (strict first).
List<Task> getDailyTasks() => _sortByDifficulty(taskCatalog.where((t) => t.frequency == TaskFrequency.daily));
List<Task> getHabitTemplates() => _sortByDifficulty(taskCatalog.where((t) => t.frequency == TaskFrequency.habit));
List<Task> getWeeklyTasks() => _sortByDifficulty(taskCatalog.where((t) => t.frequency == TaskFrequency.weekly));

/// Get tasks by category, sorted by type → level.
List<Task> getTasksByCategory(TaskCategory category) => _sortByDifficulty(taskCatalog.where((t) => t.category == category));

/// Find task by id.
Task? findTask(String id) {
  try {
    return taskCatalog.firstWhere((t) => t.id == id);
  } catch (_) {
    return null;
  }
}
