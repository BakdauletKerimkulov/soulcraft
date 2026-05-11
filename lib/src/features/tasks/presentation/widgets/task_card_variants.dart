import 'package:flutter/material.dart';

import '../../../../common_widgets/buttons.dart';
import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';

class TaskCardTrackingView extends StatelessWidget {
  const TaskCardTrackingView({
    super.key,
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

class TaskCardCounterView extends StatelessWidget {
  const TaskCardCounterView({
    super.key,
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
