import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/features/session/domain/session_rules.dart';

void main() {
  group('evaluateStrike', () {
    test('first exit: exitCount=1, not failed, warning message', () {
      final result = evaluateStrike(0);
      expect(result.exitCount, 1);
      expect(result.failed, false);
      expect(result.warning, 'Вернись, твой герой ждёт тебя');
    });

    test('second exit: exitCount=2, not failed, last chance warning', () {
      final result = evaluateStrike(1);
      expect(result.exitCount, 2);
      expect(result.failed, false);
      expect(result.warning, 'Ещё один выход — задание будет провалено');
    });

    test('third exit: exitCount=3, failed', () {
      final result = evaluateStrike(2);
      expect(result.exitCount, 3);
      expect(result.failed, true);
      expect(result.warning, 'Задание провалено');
    });

    test('fourth exit: still failed', () {
      final result = evaluateStrike(3);
      expect(result.exitCount, 4);
      expect(result.failed, true);
    });
  });

  group('returnWarning', () {
    test('exitCount=1: 2 attempts remaining', () {
      expect(returnWarning(1), 'С возвращением! Осталось 2 попытки');
    });

    test('exitCount=2: last chance', () {
      expect(returnWarning(2), 'Последний шанс. Не выходи больше');
    });
  });

  group('calculateConfidence', () {
    test('perfect session: 1.0 confidence', () {
      final c = calculateConfidence(
        backgroundExits: 0,
        backgroundSeconds: 0,
        elapsedSeconds: 600,
        expectedDuration: 600,
        answeredCheckpoints: 0,
        totalCheckpoints: 0,
      );
      expect(c, 1.0);
    });

    test('one background exit: -15%', () {
      final c = calculateConfidence(
        backgroundExits: 1,
        backgroundSeconds: 5,
        elapsedSeconds: 600,
        expectedDuration: 600,
        answeredCheckpoints: 0,
        totalCheckpoints: 0,
      );
      expect(c, 0.85);
    });

    test('too much background time: -20%', () {
      final c = calculateConfidence(
        backgroundExits: 0,
        backgroundSeconds: 200,
        elapsedSeconds: 600,
        expectedDuration: 600,
        answeredCheckpoints: 0,
        totalCheckpoints: 0,
      );
      // 200 > 600*0.2=120
      expect(c, 0.8);
    });

    test('completed too fast: -30%', () {
      final c = calculateConfidence(
        backgroundExits: 0,
        backgroundSeconds: 0,
        elapsedSeconds: 200,
        expectedDuration: 600,
        answeredCheckpoints: 0,
        totalCheckpoints: 0,
      );
      // 200 < 600*0.5=300
      expect(c, 0.7);
    });

    test('all checkpoints passed: +5% bonus', () {
      final c = calculateConfidence(
        backgroundExits: 0,
        backgroundSeconds: 0,
        elapsedSeconds: 600,
        expectedDuration: 600,
        answeredCheckpoints: 3,
        totalCheckpoints: 3,
      );
      expect(c, 1.0); // 1.0 + 0.05 clamped to 1.0
    });

    test('multiple penalties stack and clamp to 0.0', () {
      final c = calculateConfidence(
        backgroundExits: 5, // -75%
        backgroundSeconds: 500, // -20%
        elapsedSeconds: 100, // -30%
        expectedDuration: 600,
        answeredCheckpoints: 0,
        totalCheckpoints: 3,
      );
      expect(c, 0.0);
    });

    test('expectedDuration=0 skips time-based penalties', () {
      final c = calculateConfidence(
        backgroundExits: 0,
        backgroundSeconds: 100,
        elapsedSeconds: 0,
        expectedDuration: 0,
        answeredCheckpoints: 0,
        totalCheckpoints: 0,
      );
      expect(c, 1.0);
    });
  });
}
