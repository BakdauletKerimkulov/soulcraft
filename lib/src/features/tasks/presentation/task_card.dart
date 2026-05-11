import 'package:flutter/material.dart';

import '../../../common_widgets/buttons.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../domain/task.dart';
import 'completed_badge.dart';
import 'widgets/task_card_header.dart';
import 'widgets/task_card_variants.dart';

/// Task card display type based on verification capabilities.
enum _CardType { action, tracking, counter, confirm }

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.completed,
    required this.onStart,
    required this.categoryBadge,
    this.sensorProgress,
    this.sensorLabel,
    this.selfReportCount = 0,
  });

  final Task task;
  final bool completed;
  final VoidCallback onStart;
  final Widget categoryBadge;

  /// For sensor tasks: current progress 0.0–1.0.
  final double? sensorProgress;

  /// For sensor tasks: e.g. "4 521 / 10 000 шагов".
  final String? sensorLabel;

  /// For counter tasks (water): current count.
  final int selfReportCount;

  _CardType get _type {
    final v = task.verification;
    if (v is PassiveVerification) {
      if (v.sensorConfig != null) return _CardType.tracking;
      if (v.selfReportConfig case final sr?) {
        return sr.targetCount > 1 ? _CardType.counter : _CardType.confirm;
      }
    }
    return _CardType.action;
  }

  @override
  Widget build(BuildContext context) {
    final progress = sensorProgress ?? 0.0;
    final sensorTarget = task.verification is PassiveVerification
        ? (task.verification as PassiveVerification).sensorConfig?.target ?? 0
        : 0;
    final resolvedSensorLabel = sensorLabel ?? '0 / $sensorTarget'.hardcoded;

    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p8),
      child: Container(
        padding: const EdgeInsets.all(Sizes.p16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: completed
                ? AppColors.green500.withValues(alpha: 0.25)
                : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TaskCardHeader(
              icon: task.icon,
              title: task.title,
              completed: completed,
              categoryBadge: categoryBadge,
            ),
            gapH12,
            TaskCardRewards(
              coins: task.rewardCoins,
              exp: task.rewardExp,
            ),
            gapH12,
            if (completed)
              const CompletedBadge()
            else
              switch (_type) {
                _CardType.action => PrimaryButton(
                    onPressed: onStart,
                    child: Text('Начать'.hardcoded),
                  ),
                _CardType.tracking => TaskCardTrackingView(
                    progress: progress,
                    label: resolvedSensorLabel,
                  ),
                _CardType.counter => TaskCardCounterView(
                    count: selfReportCount,
                    target: (task.verification as PassiveVerification)
                        .selfReportConfig!
                        .targetCount,
                    prompt: (task.verification as PassiveVerification)
                        .selfReportConfig!
                        .prompt,
                    onPressed: onStart,
                  ),
                _CardType.confirm => SecondaryButton(
                    onPressed: onStart,
                    child: Text('Подтвердить'.hardcoded),
                  ),
              },
          ],
        ),
      ),
    );
  }
}
