import 'package:flutter/material.dart';
import '../domain/task.dart';
import '../domain/task_category.dart';
import 'step_tracking_task_card.dart';
import 'task_card.dart';

class DailyTasksTab extends StatelessWidget {
  const DailyTasksTab({
    super.key,
    required this.tasks,
    required this.completedIds,
    required this.onStartTask,
    required this.onStepsTaskCompleted,
    required this.categoryBadgeBuilder,
    this.selfReportCounts = const {},
  });

  final List<Task> tasks;
  final Set<String> completedIds;
  final void Function(Task task) onStartTask;
  final void Function(Task task) onStepsTaskCompleted;
  final Widget Function(TaskCategory category) categoryBadgeBuilder;
  final Map<String, int> selfReportCounts;

  @override
  Widget build(BuildContext context) {
    // Sort: incomplete first, completed last
    final sorted = List.of(tasks)
      ..sort((a, b) {
        final aDone = completedIds.contains(a.id) ? 1 : 0;
        final bDone = completedIds.contains(b.id) ? 1 : 0;
        return aDone.compareTo(bDone);
      });

    return ListView(
      padding: const EdgeInsets.only(bottom: 100),
      children: sorted.map((t) {
        // Step sensor task → visibility-aware card that polls only when visible.
        if (t.verification is PassiveVerification) {
          final sc = (t.verification as PassiveVerification).sensorConfig;
          if (sc != null && sc.metric == 'steps') {
            return StepTrackingTaskCard(
              task: t,
              completed: completedIds.contains(t.id),
              onStart: () => onStartTask(t),
              categoryBadge: categoryBadgeBuilder(t.category),
              onTargetReached: () => onStepsTaskCompleted(t),
            );
          }
        }

        return TaskCard(
          task: t,
          completed: completedIds.contains(t.id),
          onStart: () => onStartTask(t),
          categoryBadge: categoryBadgeBuilder(t.category),
          selfReportCount: selfReportCounts[t.id] ?? 0,
        );
      }).toList(),
    );
  }
}
