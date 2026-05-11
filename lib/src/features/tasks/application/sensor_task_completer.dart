import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/logging/app_logger.dart';
import '../domain/task.dart';
import 'daily_tasks_controller.dart';
import 'step_tracker.dart';
import 'task_completion_controller.dart';
import 'task_start_controller.dart';

part 'sensor_task_completer.g.dart';

final _log = AppLogger('SensorTaskCompleter');

/// Watches sensor data (steps) and auto-completes matching daily tasks
/// when the target is reached.
///
/// Listens to [stepTrackerProvider] and [dailyTasksProvider]. When steps
/// meet or exceed a sensor task's target, fires [completeTask] once.
@Riverpod(keepAlive: true)
class SensorTaskCompleter extends _$SensorTaskCompleter {
  final Set<String> _completedIds = {};

  @override
  void build() {
    final stepsAsync = ref.watch(stepTrackerProvider);
    final tasksAsync = ref.watch(dailyTasksProvider);

    final steps = stepsAsync.valueOrNull;
    final tasks = tasksAsync.valueOrNull;
    if (steps == null || tasks == null) return;

    for (final dt in tasks) {
      if (dt.completed) continue;
      if (_completedIds.contains(dt.task.id)) continue;

      final v = dt.task.verification;
      if (v is! PassiveVerification || v.sensorConfig == null) continue;

      final sensor = v.sensorConfig!;
      if (sensor.metric != 'steps') continue;

      if (steps >= sensor.target) {
        _completedIds.add(dt.task.id);
        _autoComplete(dt.task, steps);
      }
    }
  }

  Future<void> _autoComplete(Task task, int steps) async {
    try {
      final controller = ref.read(taskCompletionControllerProvider.notifier);
      await controller.complete(
        task: task,
        sessionDurationSeconds: 0,
        backgroundExits: 0,
      );
      // Update the tasks screen state so UI reflects completion.
      ref.read(tasksScreenControllerProvider.notifier).mergeServerCompleted(
        {task.id},
      );
      ref.invalidate(dailyTasksProvider);
      _log.info('auto-completed ${task.id} ($steps steps)');
    } catch (e) {
      _log.warning('failed to complete ${task.id}', error: e);
      _completedIds.remove(task.id);
    }
  }
}
