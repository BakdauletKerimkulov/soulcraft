import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../application/step_tracker.dart';
import '../domain/task.dart';
import 'task_card.dart';

/// Task card for step-sensor tasks.
///
/// Subscribes to [stepTrackerProvider] only while visible — scrolling
/// the card offscreen auto-disposes the provider and stops polling.
/// Fires [onTargetReached] when steps cross the task's sensor target.
class StepTrackingTaskCard extends ConsumerStatefulWidget {
  const StepTrackingTaskCard({
    super.key,
    required this.task,
    required this.completed,
    required this.onStart,
    required this.categoryBadge,
    required this.onTargetReached,
  });

  final Task task;
  final bool completed;
  final VoidCallback onStart;
  final Widget categoryBadge;
  final VoidCallback onTargetReached;

  @override
  ConsumerState<StepTrackingTaskCard> createState() =>
      _StepTrackingTaskCardState();
}

class _StepTrackingTaskCardState extends ConsumerState<StepTrackingTaskCard> {
  bool _visible = false;
  bool _fired = false;

  int get _target =>
      (widget.task.verification as PassiveVerification).sensorConfig!.target;

  String _formatSteps(int current, int target) {
    String fmt(int n) {
      if (n >= 1000) {
        return '${(n / 1000).toStringAsFixed(n % 1000 == 0 ? 0 : 1)}k';
      }
      return '$n';
    }

    return '${fmt(current)} / ${fmt(target)} шагов';
  }

  @override
  Widget build(BuildContext context) {
    // Only watch when visible and not yet completed — provider
    // auto-disposes when we stop watching, stopping the 30s poll.
    int steps = 0;
    if (_visible && !widget.completed) {
      steps = ref.watch(stepTrackerProvider).valueOrNull ?? 0;

      if (!_fired && steps >= _target) {
        _fired = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) widget.onTargetReached();
        });
      }
    }

    final progress = _target > 0 ? steps / _target : 0.0;
    final label = _formatSteps(steps, _target);

    return VisibilityDetector(
      key: Key('step-task-${widget.task.id}'),
      onVisibilityChanged: (info) {
        final visible = info.visibleFraction > 0.1;
        if (visible != _visible && mounted) {
          setState(() => _visible = visible);
        }
      },
      child: TaskCard(
        task: widget.task,
        completed: widget.completed,
        onStart: widget.onStart,
        categoryBadge: widget.categoryBadge,
        sensorProgress: progress,
        sensorLabel: label,
      ),
    );
  }
}
