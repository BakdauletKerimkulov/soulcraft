import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/data/tasks_repository.dart';
import 'package:soulcraft/src/features/tasks/domain/task.dart';
import 'package:soulcraft/src/features/tasks/domain/task_category.dart';

void main() {
  group('DailyTaskStatus.fromString', () {
    test('completed', () {
      expect(DailyTaskStatus.fromString('completed'), DailyTaskStatus.completed);
    });

    test('expired', () {
      expect(DailyTaskStatus.fromString('expired'), DailyTaskStatus.expired);
    });

    test('pending', () {
      expect(DailyTaskStatus.fromString('pending'), DailyTaskStatus.pending);
    });

    test('unknown defaults to pending', () {
      expect(DailyTaskStatus.fromString('unknown'), DailyTaskStatus.pending);
      expect(DailyTaskStatus.fromString(''), DailyTaskStatus.pending);
    });
  });

  group('CompleteTaskResult.fromJson', () {
    test('parses full response', () {
      final json = {
        'earnedCoins': 50,
        'earnedExp': 30,
        'newLevel': 2,
        'newExp': 15,
        'newCoins': 250,
        'newStats': {'focus': 11, 'communication': 10},
        'confidence': 0.85,
        'trustDelta': 0.01,
        'trustMultiplier': 1.0,
        'rewardMultiplier': 0.85,
        'levelUp': true,
        'statBoosted': 'focus',
        'sessionId': 'session_123',
      };

      final result = CompleteTaskResult.fromJson(json);
      expect(result.earnedCoins, 50);
      expect(result.earnedExp, 30);
      expect(result.newLevel, 2);
      expect(result.newExp, 15);
      expect(result.newCoins, 250);
      expect(result.newStats['focus'], 11);
      expect(result.confidence, 0.85);
      expect(result.trustDelta, 0.01);
      expect(result.trustMultiplier, 1.0);
      expect(result.rewardMultiplier, 0.85);
      expect(result.levelUp, true);
      expect(result.statBoosted, 'focus');
      expect(result.sessionId, 'session_123');
    });

    test('handles missing fields with defaults', () {
      final result = CompleteTaskResult.fromJson({});
      expect(result.earnedCoins, 0);
      expect(result.earnedExp, 0);
      expect(result.newLevel, 1);
      expect(result.newExp, 0);
      expect(result.newCoins, 0);
      expect(result.newStats, isEmpty);
      expect(result.confidence, 1.0);
      expect(result.trustDelta, 0.0);
      expect(result.trustMultiplier, 1.0);
      expect(result.rewardMultiplier, 1.0);
      expect(result.levelUp, false);
      expect(result.statBoosted, isNull);
      expect(result.sessionId, isNull);
    });

    test('handles numeric types (int/double coercion)', () {
      final json = {
        'earnedCoins': 50.0,
        'earnedExp': 30.0,
        'confidence': 1,
      };
      final result = CompleteTaskResult.fromJson(json);
      expect(result.earnedCoins, 50);
      expect(result.earnedExp, 30);
      expect(result.confidence, 1.0);
    });

    test('parses trustScore as map', () {
      final json = {
        'trustScore': {'score': 0.75, 'totalCompleted': 10, 'flagCount': 1},
      };
      final result = CompleteTaskResult.fromJson(json);
      expect(result.trustScore.score, 0.75);
      expect(result.trustScore.totalCompleted, 10);
    });

    test('trustScore defaults when not a map', () {
      final result = CompleteTaskResult.fromJson({'trustScore': 'invalid'});
      expect(result.trustScore.score, 0.5);
    });
  });

  group('DailyTask', () {
    test('completed getter', () {
      final task = DailyTask(
        task: _makeTask('t1'),
        status: DailyTaskStatus.completed,
      );
      expect(task.completed, true);
    });

    test('not completed when pending', () {
      final task = DailyTask(task: _makeTask('t1'));
      expect(task.completed, false);
    });
  });

  group('TasksException hierarchy', () {
    test('TasksUnauthenticated', () {
      const e = TasksUnauthenticated();
      expect(e.message, 'Not authenticated');
      expect(e, isA<TasksException>());
    });

    test('TasksAlreadyCompleted', () {
      const e = TasksAlreadyCompleted();
      expect(e.message, 'Already completed');
    });

    test('TasksQuotaExceeded', () {
      const e = TasksQuotaExceeded();
      expect(e.message, 'Quota exceeded, try later');
    });

    test('TasksNetworkError', () {
      const e = TasksNetworkError('timeout');
      expect(e.message, 'timeout');
    });

    test('TasksServerError', () {
      const e = TasksServerError('internal');
      expect(e.message, 'internal');
    });

    test('toString returns message', () {
      const e = TasksNetworkError('test');
      expect(e.toString(), 'test');
    });
  });
}

// Minimal task for testing
Task _makeTask(String id) {
  return Task(
    id: id,
    title: 'Test',
    category: TaskCategory.focus,
    rewardCoins: 10,
    rewardExp: 5,
    verification: const Verification.passive(
      level: VerificationLevel.basic,
      duration: 0,
    ),
  );
}
