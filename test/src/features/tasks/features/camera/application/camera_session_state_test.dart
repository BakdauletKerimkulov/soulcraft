import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/features/camera/application/camera_session_config.dart';
import 'package:soulcraft/src/features/tasks/features/camera/application/camera_session_state.dart';
import 'package:soulcraft/src/features/tasks/features/camera/domain/posture_analyzer.dart';

void main() {
  group('CameraSessionState', () {
    test('defaults', () {
      const state = CameraSessionState();
      expect(state.status, CameraSessionStatus.initializing);
      expect(state.postureResult, isNull);
      expect(state.framingIssue, FramingIssue.none);
      expect(state.holdSeconds, 0);
      expect(state.retryCount, 0);
    });

    test('copyWith updates status', () {
      const state = CameraSessionState();
      final updated = state.copyWith(status: CameraSessionStatus.detecting);
      expect(updated.status, CameraSessionStatus.detecting);
      expect(updated.holdSeconds, 0);
    });

    test('copyWith preserves unset fields', () {
      const state = CameraSessionState(
        holdSeconds: 5,
        retryCount: 2,
      );
      final updated = state.copyWith(status: CameraSessionStatus.holding);
      expect(updated.holdSeconds, 5);
      expect(updated.retryCount, 2);
    });

    test('equality', () {
      const a = CameraSessionState(
        status: CameraSessionStatus.holding,
        holdSeconds: 3,
      );
      const b = CameraSessionState(
        status: CameraSessionStatus.holding,
        holdSeconds: 3,
      );
      expect(a, equals(b));
      expect(a.hashCode, b.hashCode);
    });

    test('inequality on different status', () {
      const a = CameraSessionState(status: CameraSessionStatus.holding);
      const b = CameraSessionState(status: CameraSessionStatus.detecting);
      expect(a, isNot(equals(b)));
    });
  });

  group('CameraSessionConfig', () {
    test('defaults', () {
      const config = CameraSessionConfig();
      expect(config.holdDurationSeconds, 10);
      expect(config.maxRetries, 3);
    });

    test('equality', () {
      const a = CameraSessionConfig(holdDurationSeconds: 10);
      const b = CameraSessionConfig(holdDurationSeconds: 10);
      expect(a, equals(b));
      expect(a.hashCode, b.hashCode);
    });

    test('inequality', () {
      const a = CameraSessionConfig(holdDurationSeconds: 10);
      const b = CameraSessionConfig(holdDurationSeconds: 5);
      expect(a, isNot(equals(b)));
    });
  });

  group('CameraSessionStatus.feedbackText', () {
    test('all statuses have non-empty text', () {
      for (final status in CameraSessionStatus.values) {
        expect(status.feedbackText.isNotEmpty, true);
      }
    });

    test('specific status texts', () {
      expect(
        CameraSessionStatus.detecting.feedbackText,
        contains('камер'),
      );
      expect(
        CameraSessionStatus.success.feedbackText,
        contains('выполнено'),
      );
    });
  });
}
