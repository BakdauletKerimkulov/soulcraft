import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/features/session/domain/task_session.dart';

void main() {
  group('TaskSessionState.isActive', () {
    test('running → active', () {
      const state = TaskSessionState(status: SessionStatus.running);
      expect(state.isActive, true);
    });

    test('paused → active', () {
      const state = TaskSessionState(status: SessionStatus.paused);
      expect(state.isActive, true);
    });

    test('checkpoint → active', () {
      const state = TaskSessionState(status: SessionStatus.checkpoint);
      expect(state.isActive, true);
    });

    test('idle → not active', () {
      const state = TaskSessionState(status: SessionStatus.idle);
      expect(state.isActive, false);
    });

    test('completed → not active', () {
      const state = TaskSessionState(status: SessionStatus.completed);
      expect(state.isActive, false);
    });

    test('failed → not active', () {
      const state = TaskSessionState(status: SessionStatus.failed);
      expect(state.isActive, false);
    });

    test('cancelled → not active', () {
      const state = TaskSessionState(status: SessionStatus.cancelled);
      expect(state.isActive, false);
    });
  });

  group('TaskSessionState defaults', () {
    test('default values', () {
      const state = TaskSessionState();
      expect(state.status, SessionStatus.idle);
      expect(state.progress, 0);
      expect(state.secondsRemaining, isNull);
      expect(state.activeCheckpoint, isNull);
      expect(state.backgroundExitCount, 0);
      expect(state.totalBackgroundSeconds, 0);
      expect(state.warning, isNull);
      expect(state.checkpointAnswers, isEmpty);
    });
  });
}
