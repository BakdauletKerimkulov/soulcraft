import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/domain/evidence_log.dart';

void main() {
  final baseTime = DateTime(2026, 4, 20, 10, 0, 0);

  group('EvidenceLog.totalDuration', () {
    test('empty events → Duration.zero', () {
      final log = EvidenceLog(
        sessionId: 's1',
        taskId: 't1',
        userId: 'u1',
        createdAt: baseTime,
        events: const [],
      );
      expect(log.totalDuration, Duration.zero);
    });

    test('calculates duration from first to last event', () {
      final log = EvidenceLog(
        sessionId: 's1',
        taskId: 't1',
        userId: 'u1',
        createdAt: baseTime,
        events: [
          EvidenceEvent(
            type: EvidenceEventType.sessionStart,
            timestamp: baseTime,
          ),
          EvidenceEvent(
            type: EvidenceEventType.completed,
            timestamp: baseTime.add(const Duration(minutes: 10)),
          ),
        ],
      );
      expect(log.totalDuration, const Duration(minutes: 10));
    });
  });

  group('EvidenceLog.hasSuspiciousActivity', () {
    test('false when no suspicious events', () {
      final log = EvidenceLog(
        sessionId: 's1',
        taskId: 't1',
        userId: 'u1',
        createdAt: baseTime,
        events: [
          EvidenceEvent(
            type: EvidenceEventType.sessionStart,
            timestamp: baseTime,
          ),
          EvidenceEvent(
            type: EvidenceEventType.completed,
            timestamp: baseTime.add(const Duration(minutes: 5)),
          ),
        ],
      );
      expect(log.hasSuspiciousActivity, false);
    });

    test('true when suspicious event present', () {
      final log = EvidenceLog(
        sessionId: 's1',
        taskId: 't1',
        userId: 'u1',
        createdAt: baseTime,
        events: [
          EvidenceEvent(
            type: EvidenceEventType.suspiciousActivity,
            timestamp: baseTime,
          ),
        ],
      );
      expect(log.hasSuspiciousActivity, true);
    });
  });

  group('EvidenceLog.checkpointsPassed', () {
    test('counts only checkpointPassed events', () {
      final log = EvidenceLog(
        sessionId: 's1',
        taskId: 't1',
        userId: 'u1',
        createdAt: baseTime,
        events: [
          EvidenceEvent(
            type: EvidenceEventType.sessionStart,
            timestamp: baseTime,
          ),
          EvidenceEvent(
            type: EvidenceEventType.checkpointPassed,
            timestamp: baseTime.add(const Duration(minutes: 2)),
          ),
          EvidenceEvent(
            type: EvidenceEventType.checkpointSkipped,
            timestamp: baseTime.add(const Duration(minutes: 4)),
          ),
          EvidenceEvent(
            type: EvidenceEventType.checkpointPassed,
            timestamp: baseTime.add(const Duration(minutes: 6)),
          ),
        ],
      );
      expect(log.checkpointsPassed, 2);
    });

    test('returns 0 when no checkpoints', () {
      final log = EvidenceLog(
        sessionId: 's1',
        taskId: 't1',
        userId: 'u1',
        createdAt: baseTime,
        events: [
          EvidenceEvent(
            type: EvidenceEventType.sessionStart,
            timestamp: baseTime,
          ),
        ],
      );
      expect(log.checkpointsPassed, 0);
    });
  });

  group('EvidenceLog defaults', () {
    test('default values are correct', () {
      final log = EvidenceLog(
        sessionId: 's1',
        taskId: 't1',
        userId: 'u1',
        createdAt: baseTime,
      );
      expect(log.events, isEmpty);
      expect(log.success, isNull);
      expect(log.confidenceScore, 1.0);
      expect(log.activeSeconds, 0);
      expect(log.backgroundSeconds, 0);
      expect(log.backgroundExits, 0);
      expect(log.userTrustScore, 0.5);
    });
  });
}
