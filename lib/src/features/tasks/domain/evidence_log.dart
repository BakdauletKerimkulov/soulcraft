import 'package:freezed_annotation/freezed_annotation.dart';

part 'evidence_log.freezed.dart';
part 'evidence_log.g.dart';

/// Type of event recorded in the evidence log.
enum EvidenceEventType {
  /// Session started.
  sessionStart,

  /// App went to background.
  background,

  /// App returned to foreground.
  foreground,

  /// User completed a checkpoint.
  checkpointPassed,

  /// User skipped/failed a checkpoint.
  checkpointSkipped,

  /// Warning shown to user (1st, 2nd strike).
  warningShown,

  /// Session paused (by system or user).
  paused,

  /// Session resumed.
  resumed,

  /// Session completed successfully.
  completed,

  /// Session failed (3rd strike, timeout, etc.)
  failed,

  /// Session cancelled by user.
  cancelled,

  /// AI validation sent to server.
  aiValidationSent,

  /// AI validation result received.
  aiValidationResult,

  /// Sensor data read (steps, etc.)
  sensorRead,

  /// Media uploaded (photo).
  mediaUploaded,

  /// Self-report submitted.
  selfReport,

  /// Trust score updated.
  trustScoreUpdate,

  /// Suspicious activity detected.
  suspiciousActivity,
}

/// A single event in the evidence log.
@freezed
abstract class EvidenceEvent with _$EvidenceEvent {
  const factory EvidenceEvent({
    required EvidenceEventType type,
    required DateTime timestamp,

    /// Additional context (e.g. checkpoint id, warning text, duration in bg).
    @Default({}) Map<String, dynamic> metadata,
  }) = _EvidenceEvent;

  factory EvidenceEvent.fromJson(Map<String, dynamic> json) =>
      _$EvidenceEventFromJson(json);
}

/// Complete evidence log for one session.
@freezed
abstract class EvidenceLog with _$EvidenceLog {
  const EvidenceLog._();

  const factory EvidenceLog({
    /// Unique session ID.
    required String sessionId,

    /// Task ID this session is for.
    required String taskId,

    /// User ID.
    required String userId,

    /// When the session was created.
    required DateTime createdAt,

    /// All events in chronological order.
    @Default([]) List<EvidenceEvent> events,

    /// Final result: true = success, false = fail, null = in progress.
    bool? success,

    /// Confidence score 0.0–1.0 (how confident the system is in the result).
    @Default(1.0) double confidenceScore,

    /// Total active time in seconds (excluding background).
    @Default(0) int activeSeconds,

    /// Total background time in seconds.
    @Default(0) int backgroundSeconds,

    /// Number of background exits.
    @Default(0) int backgroundExits,

    /// Trust score at time of session.
    @Default(0.5) double userTrustScore,
  }) = _EvidenceLog;

  /// Duration of the session.
  Duration get totalDuration {
    if (events.isEmpty) return Duration.zero;
    return events.last.timestamp.difference(events.first.timestamp);
  }

  /// Whether any suspicious activity was detected.
  bool get hasSuspiciousActivity =>
      events.any((e) => e.type == EvidenceEventType.suspiciousActivity);

  /// Number of checkpoints passed.
  int get checkpointsPassed =>
      events.where((e) => e.type == EvidenceEventType.checkpointPassed).length;

  factory EvidenceLog.fromJson(Map<String, dynamic> json) =>
      _$EvidenceLogFromJson(json);
}
