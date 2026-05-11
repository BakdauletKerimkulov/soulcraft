import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/application/task_start_controller.dart';
import 'package:soulcraft/src/features/tasks/domain/task.dart';
import 'package:soulcraft/src/features/tasks/domain/task_category.dart';

void main() {
  group('TasksScreenState', () {
    test('default values', () {
      const state = TasksScreenState();
      expect(state.completedIds, isEmpty);
      expect(state.selfReportCounts, isEmpty);
      expect(state.selfReportBounds, isEmpty);
    });

    test('copyWith updates completedIds', () {
      const state = TasksScreenState();
      final updated = state.copyWith(completedIds: {'t1', 't2'});
      expect(updated.completedIds, {'t1', 't2'});
      expect(updated.selfReportCounts, isEmpty);
    });

    test('copyWith preserves unset fields', () {
      final state = TasksScreenState(
        completedIds: {'t1'},
        selfReportCounts: {'t1': 3},
      );
      final updated = state.copyWith(completedIds: {'t1', 't2'});
      expect(updated.completedIds, {'t1', 't2'});
      expect(updated.selfReportCounts, {'t1': 3});
    });
  });

  group('TaskCompleteResult.snackMessage', () {
    test('basic message', () {
      const r = TaskCompleteResult(
        earnedCoins: 50,
        earnedExp: 30,
        trustMultiplier: 1.0,
        levelUp: false,
        newLevel: 1,
      );
      expect(r.snackMessage, '+50 🪙 +30 XP');
    });

    test('trust bonus shown when > 1.0', () {
      const r = TaskCompleteResult(
        earnedCoins: 60,
        earnedExp: 36,
        trustMultiplier: 1.2,
        levelUp: false,
        newLevel: 1,
      );
      expect(r.snackMessage, contains('trust bonus ×1.2'));
    });

    test('trust penalty shown when < 1.0', () {
      const r = TaskCompleteResult(
        earnedCoins: 25,
        earnedExp: 15,
        trustMultiplier: 0.5,
        levelUp: false,
        newLevel: 1,
      );
      expect(r.snackMessage, contains('trust ×0.5'));
    });

    test('stat boost shown when not level up', () {
      const r = TaskCompleteResult(
        earnedCoins: 50,
        earnedExp: 30,
        trustMultiplier: 1.0,
        levelUp: false,
        newLevel: 1,
        statBoosted: 'focus',
      );
      expect(r.snackMessage, contains('Фокус +1'));
    });

    test('stat boost hidden on level up', () {
      const r = TaskCompleteResult(
        earnedCoins: 50,
        earnedExp: 30,
        trustMultiplier: 1.0,
        levelUp: true,
        newLevel: 2,
        statBoosted: 'focus',
      );
      expect(r.snackMessage, isNot(contains('+1')));
    });
  });

  group('TaskStartResult types', () {
    test('TaskStartCompleted', () {
      final r = TaskStartCompleted(const TaskCompleteResult(
        earnedCoins: 10,
        earnedExp: 5,
        trustMultiplier: 1.0,
        levelUp: false,
        newLevel: 1,
      ));
      expect(r, isA<TaskStartResult>());
      expect(r.result.earnedCoins, 10);
    });

    test('TaskStartTapAccepted', () {
      final r = TaskStartTapAccepted(count: 3, target: 8, icon: '💧');
      expect(r.count, 3);
      expect(r.target, 8);
      expect(r.icon, '💧');
    });

    test('TaskStartCooldown', () {
      final r = TaskStartCooldown(120);
      expect(r.remainingSeconds, 120);
    });

    test('TaskStartNeedsConfirm', () {
      final task = Task(
        id: 't1',
        title: 'Test',
        category: TaskCategory.health,
        rewardCoins: 10,
        rewardExp: 5,
        verification: const Verification.passive(
          level: VerificationLevel.basic,
          duration: 0,
        ),
      );
      final r = TaskStartNeedsConfirm(task, 'Confirm?');
      expect(r.task.id, 't1');
      expect(r.prompt, 'Confirm?');
    });

    test('TaskStartError', () {
      final r = TaskStartError('Ошибка', alreadyExists: true);
      expect(r.message, 'Ошибка');
      expect(r.alreadyExists, true);
    });

    test('TaskStartError default alreadyExists is false', () {
      final r = TaskStartError('msg');
      expect(r.alreadyExists, false);
    });
  });
}
