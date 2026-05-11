import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:soulcraft/src/features/tasks/data/self_report_repository.dart';

void main() {
  group('SelfReportState', () {
    test('default values', () {
      const state = SelfReportState();
      expect(state.count, 0);
      expect(state.firstTapAt, isNull);
      expect(state.lastTapAt, isNull);
    });

    test('toJson/fromJson round-trip', () {
      final now = DateTime(2026, 4, 20, 10, 30);
      final state = SelfReportState(
        count: 3,
        firstTapAt: now,
        lastTapAt: now.add(const Duration(minutes: 30)),
      );

      final json = state.toJson();
      final parsed = SelfReportState.fromJson(json);
      expect(parsed.count, 3);
      expect(parsed.firstTapAt, now);
      expect(parsed.lastTapAt, now.add(const Duration(minutes: 30)));
    });

    test('fromJson handles missing dates', () {
      final state = SelfReportState.fromJson({'count': 5});
      expect(state.count, 5);
      expect(state.firstTapAt, isNull);
      expect(state.lastTapAt, isNull);
    });

    test('fromJson handles null count', () {
      final state = SelfReportState.fromJson({});
      expect(state.count, 0);
    });

    test('fromJson handles invalid date strings', () {
      final state = SelfReportState.fromJson({
        'count': 1,
        'firstAt': 'invalid',
        'lastAt': '',
      });
      expect(state.firstTapAt, isNull);
      expect(state.lastTapAt, isNull);
    });
  });

  group('TapOutcome types', () {
    test('TapAccepted holds state', () {
      const state = SelfReportState(count: 1);
      const outcome = TapAccepted(state);
      expect(outcome, isA<TapOutcome>());
      expect(outcome.state.count, 1);
    });

    test('TapCooldown holds remaining seconds', () {
      const outcome = TapCooldown(300);
      expect(outcome, isA<TapOutcome>());
      expect(outcome.remainingSeconds, 300);
    });
  });

  group('SelfReportRepository', () {
    late SelfReportRepository repo;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    Future<SelfReportRepository> createRepo() async {
      final prefs = await SharedPreferences.getInstance();
      return SelfReportRepository(prefs: prefs);
    }

    test('load returns empty state for new task', () async {
      repo = await createRepo();
      final state = await repo.load('test_task');
      expect(state.count, 0);
      expect(state.firstTapAt, isNull);
    });

    test('tryTap increments count', () async {
      repo = await createRepo();
      final outcome = await repo.tryTap('test_task', cooldownSeconds: 0);
      expect(outcome, isA<TapAccepted>());
      final accepted = outcome as TapAccepted;
      expect(accepted.state.count, 1);
      expect(accepted.state.firstTapAt, isNotNull);
      expect(accepted.state.lastTapAt, isNotNull);
    });

    test('tryTap persists state', () async {
      repo = await createRepo();
      await repo.tryTap('test_task', cooldownSeconds: 0);
      final loaded = await repo.load('test_task');
      expect(loaded.count, 1);
    });

    test('clear removes state', () async {
      repo = await createRepo();
      await repo.tryTap('test_task', cooldownSeconds: 0);
      await repo.clear('test_task');
      final loaded = await repo.load('test_task');
      expect(loaded.count, 0);
    });

    test('multiple taps without cooldown all succeed', () async {
      repo = await createRepo();
      for (var i = 0; i < 5; i++) {
        final outcome = await repo.tryTap('task', cooldownSeconds: 0);
        expect(outcome, isA<TapAccepted>());
      }
      final state = await repo.load('task');
      expect(state.count, 5);
    });
  });
}
