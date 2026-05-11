import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/logging/app_logger.dart';
import '../../../routing/app_router.dart';
import '../../user/application/user_doc_sync_service.dart';
import '../data/self_report_repository.dart';
import '../data/tasks_models.dart';
import '../data/tasks_repository.dart';
import '../domain/task.dart';
import '../features/camera/presentation/camera_session_screen.dart';
import '../features/session/domain/task_session.dart';
import '../features/trust/domain/trust_effects.dart';
import '../features/trust/domain/trust_score.dart';
import 'daily_tasks_controller.dart';
import 'task_completion_controller.dart';
import 'task_start_results.dart';

export 'task_start_results.dart';

part 'task_start_controller.g.dart';

final _log = AppLogger('TaskStart');

// ── State ──

class TasksScreenState {
  const TasksScreenState({
    this.completedIds = const {},
    this.selfReportCounts = const {},
    this.selfReportBounds = const {},
  });

  final Set<String> completedIds;
  final Map<String, int> selfReportCounts;
  final Map<String, ({DateTime first, DateTime last})> selfReportBounds;

  TasksScreenState copyWith({
    Set<String>? completedIds,
    Map<String, int>? selfReportCounts,
    Map<String, ({DateTime first, DateTime last})>? selfReportBounds,
  }) {
    return TasksScreenState(
      completedIds: completedIds ?? this.completedIds,
      selfReportCounts: selfReportCounts ?? this.selfReportCounts,
      selfReportBounds: selfReportBounds ?? this.selfReportBounds,
    );
  }
}

// ── Controller ──

@riverpod
class TasksScreenController extends _$TasksScreenController {
  GoRouter get _router => ref.read(appRouterProvider);

  @override
  TasksScreenState build() => const TasksScreenState();

  // ── Hydration ──

  Future<void> hydrateSelfReports(List<DailyTask> tasks) async {
    final repo = ref.read(selfReportRepositoryProvider);
    final counts = Map<String, int>.from(state.selfReportCounts);
    final bounds = Map<String, ({DateTime first, DateTime last})>.from(
      state.selfReportBounds,
    );

    for (final dt in tasks) {
      final v = dt.task.verification;
      final sr = v is PassiveVerification ? v.selfReportConfig : null;
      if (sr == null || sr.targetCount <= 1) continue;
      final s = await repo.load(dt.task.id);
      counts[dt.task.id] = s.count;
      if (s.firstTapAt != null && s.lastTapAt != null) {
        bounds[dt.task.id] = (first: s.firstTapAt!, last: s.lastTapAt!);
      }
    }

    state = state.copyWith(selfReportCounts: counts, selfReportBounds: bounds);
  }

  void mergeServerCompleted(Set<String> serverDoneIds) {
    if (serverDoneIds.isEmpty) return;
    final merged = {...state.completedIds, ...serverDoneIds};
    if (merged.length != state.completedIds.length) {
      state = state.copyWith(completedIds: merged);
    }
  }

  // ── Start task (full orchestration) ──

  /// Start a task: apply trust effects, navigate to the correct screen,
  /// await the result, and complete.
  ///
  /// Returns a sealed [TaskStartResult] so the widget only shows UI feedback.
  Future<TaskStartResult> startTask(Task task) async {
    final effectiveTask = _prepareTask(task);
    final v = effectiveTask.verification;

    // Sensor tasks auto-complete when target is reached — no manual start.
    if (v is PassiveVerification && v.sensorConfig != null) {
      return TaskStartError('Это задание выполняется автоматически');
    }

    TaskSessionResult? sessionResult;
    double? cameraConfidence;

    switch (v) {
      case CameraVerification():
        if (kIsWeb) {
          return TaskStartError('Камера недоступна в браузере');
        }
        cameraConfidence = await _router.push<double>(
          '/tasks/camera',
          extra: CameraSessionArgs(
            taskTitle: effectiveTask.title,
            holdSeconds: v.holdDuration,
          ),
        );
        if (cameraConfidence == null) return TaskStartCancelled();

      case PassiveVerification(selfReportConfig: final sr?)
          when sr.targetCount > 1:
        return handleSelfReportTap(effectiveTask, sr);

      case PassiveVerification(selfReportConfig: final sr?):
        // Controller can't show dialogs — return signal so widget confirms.
        return TaskStartNeedsConfirm(effectiveTask, sr.prompt);

      case PassiveVerification() ||
          InteractionVerification() ||
          HybridVerification():
        sessionResult = await _router.push<TaskSessionResult>(
          '/tasks/session',
          extra: effectiveTask,
        );
        if (sessionResult?.success != true) return TaskStartCancelled();
    }

    return tryCompleteTask(
      effectiveTask,
      sessionResult: sessionResult,
      cameraConfidence: cameraConfidence,
    );
  }

  /// Called by the widget after user confirms a single self-report.
  Future<TaskStartResult> confirmAndComplete(Task task) {
    return tryCompleteTask(task);
  }

  // ── Self-report ──

  Future<TaskStartResult> handleSelfReportTap(
    Task task,
    SelfReportConfig sr,
  ) async {
    final repo = ref.read(selfReportRepositoryProvider);
    final outcome = await repo.tryTap(
      task.id,
      cooldownSeconds: sr.cooldownSeconds,
    );

    switch (outcome) {
      case TapCooldown(:final remainingSeconds):
        return TaskStartCooldown(remainingSeconds);
      case TapAccepted(:final state):
        final sr_ = state;
        final counts = Map<String, int>.from(this.state.selfReportCounts);
        final bounds = Map<String, ({DateTime first, DateTime last})>.from(
          this.state.selfReportBounds,
        );
        counts[task.id] = sr_.count;
        if (sr_.firstTapAt != null && sr_.lastTapAt != null) {
          bounds[task.id] = (first: sr_.firstTapAt!, last: sr_.lastTapAt!);
        }
        this.state = this.state.copyWith(
          selfReportCounts: counts,
          selfReportBounds: bounds,
        );

        if (sr_.count >= sr.targetCount) {
          return TaskStartCompleted(await _completeTask(task));
        }
        return TaskStartTapAccepted(
          count: sr_.count,
          target: sr.targetCount,
          icon: task.icon,
        );
    }
  }

  // ── Completion ──

  Future<TaskStartResult> tryCompleteTask(
    Task task, {
    TaskSessionResult? sessionResult,
    double? cameraConfidence,
  }) async {
    if (state.completedIds.contains(task.id)) return TaskStartCancelled();
    try {
      final result = await _completeTask(
        task,
        sessionResult: sessionResult,
        cameraConfidence: cameraConfidence,
      );
      return TaskStartCompleted(result);
    } on TasksAlreadyCompleted {
      state = state.copyWith(completedIds: {...state.completedIds, task.id});
      ref.invalidate(dailyTasksProvider);
      return TaskStartError('', alreadyExists: true);
    } on TasksException catch (e) {
      return TaskStartError('Ошибка: ${e.message}');
    } catch (e) {
      _log.error('tryCompleteTask: unexpected error', error: e);
      return TaskStartError('Не удалось засчитать задание');
    }
  }

  // ── Private ──

  Task _prepareTask(Task task) {
    final trust =
        ref.read(userDocProvider).valueOrNull?.trustScore ?? const TrustScore();
    return task.copyWith(
      verification: applyTrustEffects(task.verification, trust),
    );
  }

  Future<TaskCompleteResult> _completeTask(
    Task task, {
    TaskSessionResult? sessionResult,
    double? cameraConfidence,
  }) async {
    int sessionDurationSeconds = sessionResult?.elapsed.inSeconds ?? 0;
    final bounds = state.selfReportBounds[task.id];
    if (sessionResult == null && bounds != null) {
      sessionDurationSeconds = bounds.last.difference(bounds.first).inSeconds;
    }

    final controller = ref.read(taskCompletionControllerProvider.notifier);
    final result = await controller.complete(
      task: task,
      checkpointAnswers: sessionResult?.checkpointAnswers ?? const {},
      sessionDurationSeconds: sessionDurationSeconds,
      backgroundExits: sessionResult?.backgroundExits ?? 0,
      sessionId: sessionResult?.sessionId,
      events: sessionResult?.events ?? const [],
      cameraConfidence: cameraConfidence,
    );

    state = state.copyWith(completedIds: {...state.completedIds, task.id});
    ref.invalidate(dailyTasksProvider);

    return TaskCompleteResult(
      earnedCoins: result.earnedCoins,
      earnedExp: result.earnedExp,
      trustMultiplier: result.trustMultiplier,
      levelUp: result.levelUp,
      newLevel: result.newLevel,
      statBoosted: result.statBoosted,
    );
  }
}
