import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/habits/data/habit_suggestion.dart';

void main() {
  group('HabitSuggestion.fromMap', () {
    test('parses full map', () {
      final s = HabitSuggestion.fromMap({
        'taskId': 'habit_meditation',
        'title': 'Медитация',
        'description': '10 минут',
        'icon': '🧘',
        'category': 'focus',
        'habitTarget': 21,
        'rewardCoins': 25,
        'rewardExp': 20,
      });

      expect(s.taskId, 'habit_meditation');
      expect(s.title, 'Медитация');
      expect(s.description, '10 минут');
      expect(s.icon, '🧘');
      expect(s.category, 'focus');
      expect(s.habitTarget, 21);
      expect(s.rewardCoins, 25);
      expect(s.rewardExp, 20);
    });

    test('handles missing optional fields', () {
      final s = HabitSuggestion.fromMap({
        'taskId': 't1',
        'title': 'Test',
        'category': 'health',
      });

      expect(s.description, '');
      expect(s.icon, isNull);
      expect(s.habitTarget, 21);
      expect(s.rewardCoins, 0);
      expect(s.rewardExp, 0);
    });

    test('handles numeric type coercion', () {
      final s = HabitSuggestion.fromMap({
        'taskId': 't1',
        'title': 'Test',
        'category': 'focus',
        'habitTarget': 30.0,
        'rewardCoins': 10.5,
      });

      expect(s.habitTarget, 30);
      expect(s.rewardCoins, 10);
    });
  });
}
