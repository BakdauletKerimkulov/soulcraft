import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'habit_suggestion.dart';

part 'habit_repository.g.dart';

/// Calls `suggestHabits` and `activateHabit` Cloud Functions.
class HabitRepository {
  HabitRepository(this._functions);

  final FirebaseFunctions _functions;

  /// Fetch personalized habit suggestions for the current user.
  Future<List<HabitSuggestion>> fetchSuggestions() async {
    final result = await _functions
        .httpsCallable('suggestHabits')
        .call<Map<Object?, Object?>>({});
    final habits = (result.data['habits'] as List?) ?? const [];
    return habits
        .whereType<Map>()
        .map((m) => HabitSuggestion.fromMap(Map<String, dynamic>.from(m)))
        .toList();
  }

  /// Activate a habit for the current user.
  Future<void> activate(HabitSuggestion habit) async {
    await _functions
        .httpsCallable('activateHabit')
        .call<Map<Object?, Object?>>({
          'taskId': habit.taskId,
          'title': habit.title,
          'icon': habit.icon,
          'category': habit.category,
          'habitTarget': habit.habitTarget,
        });
  }
}

@Riverpod(keepAlive: true)
HabitRepository habitRepository(Ref ref) =>
    HabitRepository(FirebaseFunctions.instanceFor(region: 'asia-south1'));
