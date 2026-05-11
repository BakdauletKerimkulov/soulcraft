import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/domain/task.dart';
import 'package:soulcraft/src/features/tasks/domain/task_catalog.dart';
import 'package:soulcraft/src/features/tasks/domain/task_category.dart';
import 'package:soulcraft/src/features/tasks/domain/task_frequency.dart';

void main() {
  group('getDailyTasks', () {
    test('returns only daily tasks', () {
      final daily = getDailyTasks();
      expect(daily, isNotEmpty);
      for (final t in daily) {
        expect(t.frequency, TaskFrequency.daily);
      }
    });

    test('sorted by type order then level (strict first)', () {
      final daily = getDailyTasks();
      for (int i = 1; i < daily.length; i++) {
        final prev = daily[i - 1].verification;
        final curr = daily[i].verification;
        final prevTypeOrder = _typeOrder(prev);
        final currTypeOrder = _typeOrder(curr);
        if (prevTypeOrder == currTypeOrder) {
          expect(
            _levelOrder(prev.level),
            lessThanOrEqualTo(_levelOrder(curr.level)),
          );
        } else {
          expect(prevTypeOrder, lessThan(currTypeOrder));
        }
      }
    });
  });

  group('getHabitTemplates', () {
    test('returns only habit tasks', () {
      final habits = getHabitTemplates();
      expect(habits, isNotEmpty);
      for (final t in habits) {
        expect(t.frequency, TaskFrequency.habit);
      }
    });

    test('all habit tasks have a habitTarget', () {
      final habits = getHabitTemplates();
      for (final t in habits) {
        expect(t.habitTarget, isNotNull);
        expect(t.habitTarget!, greaterThan(0));
      }
    });
  });

  group('getWeeklyTasks', () {
    test('returns only weekly tasks', () {
      final weekly = getWeeklyTasks();
      expect(weekly, isNotEmpty);
      for (final t in weekly) {
        expect(t.frequency, TaskFrequency.weekly);
      }
    });
  });

  group('getTasksByCategory', () {
    test('filters by category correctly', () {
      for (final cat in TaskCategory.values) {
        final tasks = getTasksByCategory(cat);
        for (final t in tasks) {
          expect(t.category, cat);
        }
      }
    });
  });

  group('findTask', () {
    test('finds existing task by id', () {
      final task = findTask('health_steps');
      expect(task, isNotNull);
      expect(task!.id, 'health_steps');
      expect(task.title, 'Пройди 10 000 шагов');
    });

    test('returns null for non-existent id', () {
      expect(findTask('nonexistent'), isNull);
    });
  });

  group('taskCatalog integrity', () {
    test('all task ids are unique', () {
      final ids = taskCatalog.map((t) => t.id).toSet();
      expect(ids.length, taskCatalog.length);
    });

    test('all tasks have positive reward', () {
      for (final t in taskCatalog) {
        expect(t.rewardCoins, greaterThanOrEqualTo(0));
        expect(t.rewardExp, greaterThanOrEqualTo(0));
      }
    });

    test('all tasks have a title', () {
      for (final t in taskCatalog) {
        expect(t.title.isNotEmpty, true);
      }
    });
  });
}

int _typeOrder(Verification v) => switch (v) {
      PassiveVerification() => 0,
      CameraVerification() => 1,
      InteractionVerification() => 2,
      HybridVerification() => 3,
    };

int _levelOrder(VerificationLevel l) => switch (l) {
      VerificationLevel.strict => 0,
      VerificationLevel.enhanced => 1,
      VerificationLevel.basic => 2,
    };
