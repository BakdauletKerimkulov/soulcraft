import 'package:flutter/material.dart';

import '../../../common_widgets/buttons.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../domain/task.dart';
import 'completed_badge.dart';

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
            // Header row: icon + title + category
            Row(
              children: [
                if (task.icon != null) ...[
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(Sizes.p12),
                    ),
                    child: Center(
                      child: Text(
                        task.icon!,
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                  gapW12,
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          decoration: completed
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      gapH4,
                      categoryBadge,
                    ],
                  ),
                ),
              ],
            ),
            gapH12,
            // Rewards
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.yellow400.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '+${task.rewardCoins} 🪙'.hardcoded,
                    style: const TextStyle(
                      color: AppColors.yellow400,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                gapW8,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.green500.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '+${task.rewardExp} XP'.hardcoded,
                    style: const TextStyle(
                      color: AppColors.green500,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            gapH12,
            // Bottom section — depends on card type
            if (completed)
              const CompletedBadge()
            else
              switch (_type) {
                _CardType.action => PrimaryButton(
                    onPressed: onStart,
                    child: Text('Начать'.hardcoded),
                  ),
                _CardType.tracking => _TrackingView(
                    progress: progress,
                    label: resolvedSensorLabel,
                  ),
                _CardType.counter => _CounterView(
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

class _TrackingView extends StatelessWidget {
  const _TrackingView({
    required this.progress,
    required this.label,
  });

  final double progress;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Прогресс'.hardcoded,
              style: const TextStyle(color: AppColors.slate400, fontSize: 12),
            ),
            Text(
              label,
              style: const TextStyle(color: AppColors.slate400, fontSize: 12),
            ),
          ],
        ),
        gapH8,
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 6,
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation(
              progress >= 1.0 ? AppColors.green500 : AppColors.yellow400,
            ),
          ),
        ),
        gapH8,
        Center(
          child: Text(
            'Данные из приложения Здоровье'.hardcoded,
            style: TextStyle(
              color: AppColors.slate400.withValues(alpha: 0.6),
              fontSize: 11,
            ),
          ),
        ),
      ],
    );
  }
}

class _CounterView extends StatelessWidget {
  const _CounterView({
    required this.count,
    required this.target,
    required this.prompt,
    required this.onPressed,
  });

  final int count;
  final int target;
  final String prompt;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final progress = count / target;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$count / $target'.hardcoded,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              prompt,
              style: const TextStyle(color: AppColors.slate400, fontSize: 12),
            ),
          ],
        ),
        gapH8,
        ClipRRect(
          borderRadius: BorderRadius.circular(Sizes.p4),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: Colors.white.withValues(alpha: 0.15),
            valueColor: AlwaysStoppedAnimation(
              progress >= 1.0 ? AppColors.green500 : AppColors.blue300,
            ),
          ),
        ),
        gapH12,
        SecondaryButton(
          onPressed: onPressed,
          child: Text('+1 стакан'.hardcoded),
        ),
      ],
    );
  }
}
