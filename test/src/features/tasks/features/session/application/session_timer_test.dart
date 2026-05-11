import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/features/session/application/session_timer.dart';

void main() {
  // SessionTimer uses Stopwatch (real wall-clock), so fakeAsync won't advance
  // elapsed time. We test lifecycle/state transitions instead.

  group('SessionTimer', () {
    test('isRunning after start', () {
      final timer = SessionTimer(
        totalSeconds: 10,
        onTick: (_, __) {},
        onFinished: () {},
      );
      timer.start();
      expect(timer.isRunning, true);
      timer.dispose();
    });

    test('isRunning false after pause', () {
      final timer = SessionTimer(
        totalSeconds: 10,
        onTick: (_, __) {},
        onFinished: () {},
      );
      timer.start();
      timer.pause();
      expect(timer.isRunning, false);
      timer.dispose();
    });

    test('isRunning true after resume', () {
      final timer = SessionTimer(
        totalSeconds: 10,
        onTick: (_, __) {},
        onFinished: () {},
      );
      timer.start();
      timer.pause();
      timer.resume();
      expect(timer.isRunning, true);
      timer.dispose();
    });

    test('isRunning false after stop', () {
      final timer = SessionTimer(
        totalSeconds: 10,
        onTick: (_, __) {},
        onFinished: () {},
      );
      timer.start();
      timer.stop();
      expect(timer.isRunning, false);
    });

    test('resume after stop does not restart', () {
      final timer = SessionTimer(
        totalSeconds: 10,
        onTick: (_, __) {},
        onFinished: () {},
      );
      timer.start();
      timer.stop();
      timer.resume();
      expect(timer.isRunning, false);
    });

    test('start is idempotent', () {
      final timer = SessionTimer(
        totalSeconds: 10,
        onTick: (_, __) {},
        onFinished: () {},
      );
      timer.start();
      timer.start();
      expect(timer.isRunning, true);
      timer.dispose();
    });

    test('elapsedSeconds starts at 0', () {
      final timer = SessionTimer(
        totalSeconds: 10,
        onTick: (_, __) {},
        onFinished: () {},
      );
      expect(timer.elapsedSeconds, 0);
    });

    test('dispose stops timer', () {
      final timer = SessionTimer(
        totalSeconds: 10,
        onTick: (_, __) {},
        onFinished: () {},
      );
      timer.start();
      timer.dispose();
      expect(timer.isRunning, false);
    });

    test('totalSeconds is stored', () {
      final timer = SessionTimer(
        totalSeconds: 42,
        onTick: (_, __) {},
        onFinished: () {},
      );
      expect(timer.totalSeconds, 42);
    });
  });
}
