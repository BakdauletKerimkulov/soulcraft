import 'package:flutter/material.dart';
import '../../../common_widgets/buttons.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../common_widgets/pill.dart';
import '../../../localization/string_hardcoded.dart';
import '../domain/task.dart';
import 'completed_badge.dart';

class HabitCard extends StatelessWidget {
  const HabitCard({
    super.key,
    required this.task,
    required this.streak,
    this.completedDays = 0,
    required this.doneToday,
    required this.onStart,
    required this.categoryBadge,
  });

  final Task task;
  final int streak;
  final int completedDays;
  final bool doneToday;
  final VoidCallback onStart;
  final Widget categoryBadge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p8),
      child: Container(
        padding: const EdgeInsets.all(Sizes.p16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: doneToday
                ? AppColors.green500.withValues(alpha: 0.25)
                : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(Sizes.p12),
                  ),
                  child: Center(
                    child: Text(task.icon ?? '🔄', style: const TextStyle(fontSize: 20)),
                  ),
                ),
                gapW12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(task.title,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                      gapH4,
                      categoryBadge,
                    ],
                  ),
                ),
                Pill(
                  bg: AppColors.orange400.withValues(alpha: 0.15),
                  border: AppColors.orange400.withValues(alpha: 0.25),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.local_fire_department, color: AppColors.orange400, size: 16),
                      gapW4,
                      Text('$streak',
                          style: const TextStyle(
                              color: AppColors.orange400, fontSize: 13, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            gapH12,
            if (task.habitTarget != null) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Прогресс'.hardcoded,
                      style: const TextStyle(color: AppColors.slate400, fontSize: 12)),
                  Text('$completedDays / ${task.habitTarget} дней'.hardcoded,
                      style: const TextStyle(color: AppColors.slate400, fontSize: 12)),
                ],
              ),
              gapH8,
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (task.habitTarget! > 0 ? completedDays / task.habitTarget! : 0.0).clamp(0.0, 1.0),
                  minHeight: 6,
                  backgroundColor: Colors.white.withValues(alpha: 0.1),
                  valueColor: AlwaysStoppedAnimation(
                    completedDays >= (task.habitTarget ?? 0) ? AppColors.green500 : AppColors.yellow400,
                  ),
                ),
              ),
              gapH12,
            ],
            SizedBox(
              width: double.infinity,
              child: doneToday
                  ? CompletedBadge(label: 'Выполнено сегодня'.hardcoded)
                  : PrimaryButton(
                      onPressed: onStart,
                      child: Text('Выполнить'.hardcoded),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
