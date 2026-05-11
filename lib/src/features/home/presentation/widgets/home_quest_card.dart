import 'package:flutter/material.dart';

import '../../../../common_widgets/buttons.dart';
import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';
import '../../../tasks/domain/task.dart';

/// Highlighted quest row on the home screen — tap "Start" to launch
/// the task directly.
class HomeQuestCard extends StatelessWidget {
  const HomeQuestCard({
    super.key,
    required this.task,
    required this.onStart,
  });

  final Task task;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Sizes.p16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.yellow400.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                gapH4,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Sizes.p8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.green500.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '+${task.rewardExp} XP',
                    style: const TextStyle(
                      color: AppColors.green500,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          PrimaryButton(
            expand: false,
            onPressed: onStart,
            child: Text('Start'.hardcoded),
          ),
        ],
      ),
    );
  }
}
