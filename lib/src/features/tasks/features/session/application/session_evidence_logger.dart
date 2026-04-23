import '../../../domain/evidence_log.dart';
import '../domain/session_rules.dart';

/// Tracks events during a session and produces a finalized [EvidenceLog].
///
/// Pure Dart class — no Flutter, no Ref.
class SessionEvidenceLogger {
  SessionEvidenceLogger({
    required String sessionId,
    required String taskId,
    required String userId,
  }) : _log = EvidenceLog(
          sessionId: sessionId,
          taskId: taskId,
          userId: userId,
          createdAt: DateTime.now(),
        );

  EvidenceLog _log;
  EvidenceLog get log => _log;

  String get sessionId => _log.sessionId;

  /// Append an event to the log.
  void logEvent(EvidenceEventType type, [Map<String, dynamic>? metadata]) {
    _log = _log.copyWith(
      events: [
        ..._log.events,
        EvidenceEvent(
          type: type,
          timestamp: DateTime.now(),
          metadata: metadata ?? {},
        ),
      ],
    );
  }

  /// Finalize the log with session results and compute confidence.
  EvidenceLog finalize({
    required bool success,
    required int activeSeconds,
    required int backgroundSeconds,
    required int backgroundExits,
    required int elapsedSeconds,
    required int expectedDuration,
    required int answeredCheckpoints,
    required int totalCheckpoints,
    String? failReason,
  }) {
    logEvent(
      success ? EvidenceEventType.completed : EvidenceEventType.failed,
      {
        'reason': failReason,
        'activeSec': activeSeconds,
        'bgSec': backgroundSeconds,
      },
    );

    _log = _log.copyWith(
      success: success,
      activeSeconds: activeSeconds,
      backgroundSeconds: backgroundSeconds,
      backgroundExits: backgroundExits,
      confidenceScore: calculateConfidence(
        backgroundExits: backgroundExits,
        backgroundSeconds: backgroundSeconds,
        elapsedSeconds: elapsedSeconds,
        expectedDuration: expectedDuration,
        answeredCheckpoints: answeredCheckpoints,
        totalCheckpoints: totalCheckpoints,
      ),
    );

    return _log;
  }
}
