import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/domain/evidence_log.dart';
import 'package:soulcraft/src/features/tasks/features/session/application/session_evidence_logger.dart';

void main() {
  late SessionEvidenceLogger logger;

  setUp(() {
    logger = SessionEvidenceLogger(
      sessionId: 'test_session',
      taskId: 'test_task',
      userId: 'user1',
    );
  });

  group('SessionEvidenceLogger', () {
    test('initial log has correct ids', () {
      expect(logger.sessionId, 'test_session');
      expect(logger.log.taskId, 'test_task');
      expect(logger.log.userId, 'user1');
      expect(logger.log.events, isEmpty);
    });

    test('logEvent appends events', () {
      logger.logEvent(EvidenceEventType.sessionStart);
      logger.logEvent(EvidenceEventType.background, {'strike': 1});

      expect(logger.log.events.length, 2);
      expect(logger.log.events[0].type, EvidenceEventType.sessionStart);
      expect(logger.log.events[1].type, EvidenceEventType.background);
      expect(logger.log.events[1].metadata['strike'], 1);
    });

    test('logEvent preserves chronological order', () {
      logger.logEvent(EvidenceEventType.sessionStart);
      logger.logEvent(EvidenceEventType.checkpointPassed);
      logger.logEvent(EvidenceEventType.completed);

      final times = logger.log.events.map((e) => e.timestamp).toList();
      for (int i = 1; i < times.length; i++) {
        expect(
          times[i].isAfter(times[i - 1]) || times[i] == times[i - 1],
          true,
        );
      }
    });

    test('finalize sets success and metrics', () {
      logger.logEvent(EvidenceEventType.sessionStart);

      final log = logger.finalize(
        success: true,
        activeSeconds: 580,
        backgroundSeconds: 20,
        backgroundExits: 1,
        elapsedSeconds: 600,
        expectedDuration: 600,
        answeredCheckpoints: 2,
        totalCheckpoints: 2,
      );

      expect(log.success, true);
      expect(log.activeSeconds, 580);
      expect(log.backgroundSeconds, 20);
      expect(log.backgroundExits, 1);
      expect(log.confidenceScore, greaterThan(0));
      expect(log.confidenceScore, lessThanOrEqualTo(1.0));
    });

    test('finalize adds completed event', () {
      logger.logEvent(EvidenceEventType.sessionStart);
      final log = logger.finalize(
        success: true,
        activeSeconds: 600,
        backgroundSeconds: 0,
        backgroundExits: 0,
        elapsedSeconds: 600,
        expectedDuration: 600,
        answeredCheckpoints: 0,
        totalCheckpoints: 0,
      );

      expect(
        log.events.last.type,
        EvidenceEventType.completed,
      );
    });

    test('finalize adds failed event on failure', () {
      logger.logEvent(EvidenceEventType.sessionStart);
      final log = logger.finalize(
        success: false,
        activeSeconds: 100,
        backgroundSeconds: 0,
        backgroundExits: 3,
        elapsedSeconds: 100,
        expectedDuration: 600,
        answeredCheckpoints: 0,
        totalCheckpoints: 2,
        failReason: '3 strikes',
      );

      expect(log.success, false);
      expect(log.events.last.type, EvidenceEventType.failed);
      expect(log.events.last.metadata['reason'], '3 strikes');
    });

    test('finalize computes confidence correctly', () {
      logger.logEvent(EvidenceEventType.sessionStart);

      // Perfect session
      final perfect = logger.finalize(
        success: true,
        activeSeconds: 600,
        backgroundSeconds: 0,
        backgroundExits: 0,
        elapsedSeconds: 600,
        expectedDuration: 600,
        answeredCheckpoints: 2,
        totalCheckpoints: 2,
      );
      expect(perfect.confidenceScore, 1.0);
    });

    test('finalize with bad metrics lowers confidence', () {
      final badLogger = SessionEvidenceLogger(
        sessionId: 's2',
        taskId: 't2',
        userId: 'u2',
      );
      badLogger.logEvent(EvidenceEventType.sessionStart);

      final bad = badLogger.finalize(
        success: true,
        activeSeconds: 100,
        backgroundSeconds: 200,
        backgroundExits: 3,
        elapsedSeconds: 100,
        expectedDuration: 600,
        answeredCheckpoints: 0,
        totalCheckpoints: 2,
      );
      expect(bad.confidenceScore, lessThan(1.0));
    });
  });
}
