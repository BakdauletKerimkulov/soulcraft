import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/evidence_log.dart';
import '../../../domain/task.dart';

part 'task_session.freezed.dart';
part 'task_session.g.dart';

/// Current state of a verification session.
enum SessionStatus {
  /// Not started yet.
  idle,

  /// Session is running (timer counting, user active).
  running,

  /// Session paused (app went to background).
  paused,

  /// Waiting for user to complete a checkpoint.
  checkpoint,

  /// Session completed successfully.
  completed,

  /// Session failed (too many exits, timer expired with no confirmation, etc.)
  failed,

  /// User cancelled the session.
  cancelled,
}

/// Snapshot of session state — emitted by the session controller.
@freezed
abstract class TaskSessionState with _$TaskSessionState {
  const TaskSessionState._();

  const factory TaskSessionState({
    @Default(SessionStatus.idle) SessionStatus status,

    /// 0.0–1.0 overall progress.
    @Default(0) double progress,

    /// Seconds remaining (if timed).
    int? secondsRemaining,

    /// Current checkpoint to show (if status == checkpoint).
    SessionCheckpoint? activeCheckpoint,

    /// Number of background exits so far.
    @Default(0) int backgroundExitCount,

    /// Total seconds spent in background.
    @Default(0) int totalBackgroundSeconds,

    /// Warning message to show (e.g. "Вернись в приложение").
    String? warning,

    /// Collected checkpoint answers.
    @Default({}) Map<String, String> checkpointAnswers,
  }) = _TaskSessionState;

  bool get isActive =>
      status == SessionStatus.running ||
      status == SessionStatus.paused ||
      status == SessionStatus.checkpoint;

  factory TaskSessionState.fromJson(Map<String, dynamic> json) =>
      _$TaskSessionStateFromJson(json);
}

/// Result returned when session ends.
@freezed
abstract class TaskSessionResult with _$TaskSessionResult {
  const factory TaskSessionResult({
    required bool success,
    required String taskId,
    required Duration elapsed,
    @Default({}) Map<String, String> checkpointAnswers,

    /// Unique session ID — forwarded to the server for evidence persistence.
    String? sessionId,

    /// Background exit count during the session.
    @Default(0) int backgroundExits,

    /// Full audit trail — forwarded to the server and written to
    /// `users/{uid}/sessions/{sessionId}`.
    @Default([]) List<EvidenceEvent> events,

    String? failReason,
  }) = _TaskSessionResult;

  factory TaskSessionResult.fromJson(Map<String, dynamic> json) =>
      _$TaskSessionResultFromJson(json);
}
