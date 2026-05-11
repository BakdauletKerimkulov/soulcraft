import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../domain/evidence_log.dart';
import '../../../domain/task.dart';
import '../../checkpoint/domain/checkpoint_type.dart';
import '../domain/session_rules.dart';
import '../domain/task_session.dart';
import 'session_evidence_logger.dart';

part 'task_session_service.g.dart';

/// Orchestrates a single task verification session as a Riverpod Notifier.
///
/// UI watches `ref.watch(taskSessionControllerProvider)` for state updates.
/// No stream subscriptions needed — Riverpod handles lifecycle automatically.
@riverpod
class TaskSessionNotifier extends _$TaskSessionNotifier {
  late Task _task;
  late Verification _config;
  Timer? _timer;
  DateTime? _backgroundStart;
  int _elapsedSeconds = 0;
  int _bgSeconds = 0;
  bool _disposed = false;
  final Map<String, String> _answers = {};
  final List<SessionCheckpoint> _pendingCheckpoints = [];
  Completer<TaskSessionResult>? _outcome;

  SessionEvidenceLogger? _evidence;
  SessionEvidenceLogger? get evidence => _evidence;

  @override
  TaskSessionState build() {
    ref.onDispose(_cleanup);
    final link = ref.keepAlive();
    ref.onDispose(link.close);
    return const TaskSessionState();
  }

  /// Future that resolves when the session ends.
  Future<TaskSessionResult> get done =>
      (_outcome ??= Completer<TaskSessionResult>()).future;

  // ── Start ──

  Future<void> start(Task task, {String userId = 'local'}) async {
    if (_disposed) return;
    _task = task;
    _config = task.verification;
    _timer?.cancel();
    _outcome = Completer<TaskSessionResult>();
    _elapsedSeconds = 0;
    _bgSeconds = 0;
    _answers.clear();
    final checkpoints = _config.checkpoints.isNotEmpty
        ? _config.checkpoints
        : [
            SessionCheckpoint(
              id: 'default',
              type: _config is InteractionVerification &&
                      (_config as InteractionVerification).requiresMedia
                  ? CheckpointType.photo
                  : CheckpointType.text,
              prompt: task.description ?? task.title,
            ),
          ];
    _pendingCheckpoints
      ..clear()
      ..addAll(checkpoints);

    _evidence = SessionEvidenceLogger(
      sessionId: '${task.id}_${DateTime.now().millisecondsSinceEpoch}',
      taskId: task.id,
      userId: userId,
    );
    _evidence!.logEvent(EvidenceEventType.sessionStart);

    if (_config.durationSeconds != null) {
      state = state.copyWith(
        status: SessionStatus.running,
        secondsRemaining: _config.durationSeconds,
        progress: 0,
      );
      _startTimer();
    } else {
      state = state.copyWith(
        status: SessionStatus.checkpoint,
        progress: 0,
        activeCheckpoint:
            _pendingCheckpoints.isNotEmpty ? _pendingCheckpoints.first : null,
      );
    }
  }

  // ── Cancel ──

  void cancel() {
    _timer?.cancel();
    _evidence?.logEvent(EvidenceEventType.cancelled);
    state = state.copyWith(status: SessionStatus.cancelled);
    _complete(false, failReason: 'Отменено пользователем');
  }

  // ── Background / Foreground ──

  void onBackground() {
    if (!state.isActive) return;
    _backgroundStart = DateTime.now();
    _timer?.cancel();

    final strike = evaluateStrike(state.backgroundExitCount);
    _evidence?.logEvent(
      EvidenceEventType.background,
      {'strike': strike.exitCount},
    );

    if (strike.failed) {
      _evidence?.logEvent(
        EvidenceEventType.failed,
        {'reason': '3_strikes'},
      );
      state = state.copyWith(
        status: SessionStatus.failed,
        backgroundExitCount: strike.exitCount,
        warning: strike.warning,
      );
      _complete(false, failReason: 'Задание провалено');
      return;
    }

    _evidence?.logEvent(
      EvidenceEventType.warningShown,
      {'strike': strike.exitCount, 'text': strike.warning},
    );
    state = state.copyWith(
      status: SessionStatus.paused,
      backgroundExitCount: strike.exitCount,
      warning: strike.warning,
    );
  }

  void onForeground() {
    if (state.status != SessionStatus.paused) return;

    final bgDuration = _backgroundStart != null
        ? DateTime.now().difference(_backgroundStart!).inSeconds
        : 0;
    final totalBg = state.totalBackgroundSeconds + bgDuration;
    _bgSeconds = totalBg;
    _backgroundStart = null;

    _evidence?.logEvent(
      EvidenceEventType.foreground,
      {'bgDurationSec': bgDuration, 'totalBgSec': totalBg},
    );

    final warning = returnWarning(state.backgroundExitCount);
    state = state.copyWith(
      status: SessionStatus.running,
      totalBackgroundSeconds: totalBg,
      warning: warning,
    );
    _startTimer();

    Future.delayed(const Duration(seconds: 3), () {
      if (!_disposed && state.status == SessionStatus.running) {
        state = state.copyWith(warning: null);
      }
    });
  }

  // ── Checkpoints ──

  void submitCheckpoint(String checkpointId, {String answer = ''}) {
    _answers[checkpointId] = answer;
    _pendingCheckpoints.removeWhere((c) => c.id == checkpointId);
    _evidence?.logEvent(
      EvidenceEventType.checkpointPassed,
      {'checkpointId': checkpointId, 'hasAnswer': answer.isNotEmpty},
    );

    if (_config.durationSeconds != null) {
      state = state.copyWith(
        status: SessionStatus.running,
        activeCheckpoint: null,
        checkpointAnswers: Map.from(_answers),
      );
      _startTimer();
    } else {
      if (_pendingCheckpoints.isNotEmpty) {
        state = state.copyWith(
          status: SessionStatus.checkpoint,
          activeCheckpoint: _pendingCheckpoints.first,
          progress:
              1.0 - (_pendingCheckpoints.length / _config.checkpoints.length),
          checkpointAnswers: Map.from(_answers),
        );
      } else {
        state = state.copyWith(
          status: SessionStatus.completed,
          progress: 1.0,
          activeCheckpoint: null,
          checkpointAnswers: Map.from(_answers),
        );
        _complete(true);
      }
    }
  }

  // ── Timer ──

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_disposed) return;
      _elapsedSeconds++;
      final total = _config.durationSeconds!;
      final remaining = total - _elapsedSeconds;
      final progress = (_elapsedSeconds / total).clamp(0.0, 1.0);

      final nextCp = _nextCheckpoint(progress);
      if (nextCp != null) {
        _timer?.cancel();
        state = state.copyWith(
          status: SessionStatus.checkpoint,
          progress: progress,
          secondsRemaining: remaining.clamp(0, total),
          activeCheckpoint: nextCp,
        );
        return;
      }

      if (remaining <= 0) {
        _timer?.cancel();
        final finalCp =
            _pendingCheckpoints.where((c) => c.atProgress == 1.0).firstOrNull;
        if (finalCp != null) {
          state = state.copyWith(
            status: SessionStatus.checkpoint,
            progress: 1.0,
            secondsRemaining: 0,
            activeCheckpoint: finalCp,
          );
        } else {
          state = state.copyWith(
            status: SessionStatus.completed,
            progress: 1.0,
            secondsRemaining: 0,
          );
          _complete(true);
        }
        return;
      }

      state = state.copyWith(
        progress: progress,
        secondsRemaining: remaining,
      );
    });
  }

  SessionCheckpoint? _nextCheckpoint(double progress) {
    for (final cp in _pendingCheckpoints) {
      if (cp.atProgress == null) continue;
      if (cp.atProgress == 1.0) continue;
      if (progress >= cp.atProgress!) return cp;
    }
    return null;
  }

  // ── Completion ──

  void _complete(bool success, {String? failReason}) {
    _timer?.cancel();
    final activeSeconds = _elapsedSeconds - _bgSeconds;

    final log = _evidence?.finalize(
      success: success,
      activeSeconds: activeSeconds,
      backgroundSeconds: _bgSeconds,
      backgroundExits: state.backgroundExitCount,
      elapsedSeconds: _elapsedSeconds,
      expectedDuration: _config.durationSeconds ?? 60,
      answeredCheckpoints: _answers.length,
      totalCheckpoints: _config.checkpoints.length,
      failReason: failReason,
    );

    if (_outcome != null && !_outcome!.isCompleted) {
      _outcome!.complete(TaskSessionResult(
        success: success,
        taskId: _task.id,
        elapsed: Duration(seconds: _elapsedSeconds),
        checkpointAnswers: Map.from(_answers),
        sessionId: log?.sessionId,
        backgroundExits: state.backgroundExitCount,
        events: log != null ? List.of(log.events) : [],
        failReason: failReason,
      ));
    }
  }

  // ── Cleanup ──

  void _cleanup() {
    _disposed = true;
    _timer?.cancel();
    if (_outcome != null && !_outcome!.isCompleted) {
      _outcome!.complete(TaskSessionResult(
        success: false,
        taskId: _task.id,
        elapsed: Duration(seconds: _elapsedSeconds),
        failReason: 'disposed',
      ));
    }
  }
}
