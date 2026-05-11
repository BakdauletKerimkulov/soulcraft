import 'package:flutter/material.dart';

import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';

class TaskCardHeader extends StatelessWidget {
  const TaskCardHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.completed,
    required this.categoryBadge,
  });

  final String? icon;
  final String title;
  final bool completed;
  final Widget categoryBadge;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(Sizes.p12),
            ),
            child: Center(
              child: Text(icon!, style: const TextStyle(fontSize: 20)),
            ),
          ),
          gapW12,
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  decoration: completed ? TextDecoration.lineThrough : null,
                ),
              ),
              gapH4,
              categoryBadge,
            ],
          ),
        ),
      ],
    );
  }
}

class TaskCardRewards extends StatelessWidget {
  const TaskCardRewards({
    super.key,
    required this.coins,
    required this.exp,
  });

  final int coins;
  final int exp;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: Sizes.p8, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.yellow400.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '+$coins 🪙'.hardcoded,
            style: const TextStyle(
              color: AppColors.yellow400,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        gapW8,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: Sizes.p8, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.green500.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '+$exp XP'.hardcoded,
            style: const TextStyle(
              color: AppColors.green500,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
