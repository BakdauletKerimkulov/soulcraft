import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/habit_repository.dart';
import '../data/habit_suggestion.dart';

part 'habit_selection_controller.g.dart';

/// Loads habit suggestions from the server.
///
/// Refreshes once per mount. Re-fetch via `ref.invalidate`.
@riverpod
Future<List<HabitSuggestion>> habitSuggestions(Ref ref) {
  return ref.read(habitRepositoryProvider).fetchSuggestions();
}

/// Controller for activating a selected habit.
///
/// State tracks which task id is currently being activated so the UI can
/// show a per-row spinner.
@riverpod
class HabitActivation extends _$HabitActivation {
  @override
  FutureOr<String?> build() => null;

  Future<void> activate(HabitSuggestion habit) async {
    state = AsyncData(habit.taskId);
    state = await AsyncValue.guard(() async {
      await ref.read(habitRepositoryProvider).activate(habit);
      return habit.taskId;
    });
  }

  void reset() {
    state = const AsyncData(null);
  }
}
