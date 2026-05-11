import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/character/domain/character_model.dart';
import 'package:soulcraft/src/features/tasks/domain/task_category.dart';
import 'package:soulcraft/src/features/user/application/rewards_controller.dart';

void main() {
  group('RewardsController.addExp', () {
    test('adds exp without level up', () {
      const c = Character(name: 'Hero', level: 1, exp: 20);
      final result = RewardsController.addExp(c, 30);
      expect(result.exp, 50);
      expect(result.level, 1);
    });

    test('level up when exp exceeds threshold', () {
      const c = Character(name: 'Hero', level: 1, exp: 80);
      final result = RewardsController.addExp(c, 30);
      // 80 + 30 = 110 → level 1 needs 100 → level 2 with 10 remaining
      expect(result.level, 2);
      expect(result.exp, 10);
    });

    test('multiple level ups', () {
      const c = Character(name: 'Hero', level: 1, exp: 0);
      // Level 1 needs 100, level 2 needs 200, total 300
      final result = RewardsController.addExp(c, 350);
      // 350 → level 1 (100) → 250 → level 2 (200) → 50 → level 3
      expect(result.level, 3);
      expect(result.exp, 50);
    });

    test('zero exp: no change', () {
      const c = Character(name: 'Hero', level: 3, exp: 42);
      final result = RewardsController.addExp(c, 0);
      expect(result.level, 3);
      expect(result.exp, 42);
    });

    test('exact level up (no remainder)', () {
      const c = Character(name: 'Hero', level: 1, exp: 50);
      final result = RewardsController.addExp(c, 50);
      expect(result.level, 2);
      expect(result.exp, 0);
    });
  });

  group('RewardsController.bumpStat', () {
    const stats = Stats(
      focus: 10,
      communication: 15,
      creativity: 20,
      physical: 25,
      family: 30,
    );

    test('focus category bumps focus stat', () {
      final result = RewardsController.computeStatBump(stats, TaskCategory.focus, 5);
      expect(result.focus, 15);
      expect(result.communication, 15); // unchanged
    });

    test('communication category', () {
      final result =
          RewardsController.computeStatBump(stats, TaskCategory.communication, 3);
      expect(result.communication, 18);
    });

    test('creativity category', () {
      final result =
          RewardsController.computeStatBump(stats, TaskCategory.creativity, 2);
      expect(result.creativity, 22);
    });

    test('health category bumps physical stat', () {
      final result =
          RewardsController.computeStatBump(stats, TaskCategory.health, 1);
      expect(result.physical, 26);
    });

    test('family category', () {
      final result =
          RewardsController.computeStatBump(stats, TaskCategory.family, 10);
      expect(result.family, 40);
    });

    test('clamps at 0 (floor)', () {
      final result =
          RewardsController.computeStatBump(stats, TaskCategory.focus, -20);
      expect(result.focus, 0);
    });

    test('clamps at 100 (ceiling)', () {
      final highStats = stats.copyWith(family: 95);
      final result =
          RewardsController.computeStatBump(highStats, TaskCategory.family, 10);
      expect(result.family, 100);
    });
  });
}
