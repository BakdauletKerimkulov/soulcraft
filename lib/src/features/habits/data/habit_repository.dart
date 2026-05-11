import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/firebase/firebase_providers.dart';

import 'habit_suggestion.dart';

part 'habit_repository.g.dart';

/// Calls `suggestHabits` and `activateHabit` Cloud Functions, and provides
/// a Firestore stream for active habits.
class HabitRepository {
  HabitRepository(this._functions, this._firestore);

  final FirebaseFunctions _functions;
  final FirebaseFirestore _firestore;

  /// Streams active habit documents for the given user.
  Stream<List<Map<String, dynamic>>> watchActiveHabits(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('habits')
        .where('status', isEqualTo: 'active')
        .snapshots()
        .map((snap) => snap.docs.map((d) => d.data()).toList());
  }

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
HabitRepository habitRepository(Ref ref) => HabitRepository(
      FirebaseFunctions.instanceFor(region: kCloudFunctionsRegion),
      FirebaseFirestore.instance,
    );
