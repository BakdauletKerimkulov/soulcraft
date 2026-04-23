import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../habits/application/habits_controller.dart';
import '../../habits/presentation/habit_selection_sheet.dart';
import '../domain/task.dart';
import '../domain/task_category.dart';
import 'habit_card.dart';

class HabitsTab extends ConsumerWidget {
  const HabitsTab({
    super.key,
    required this.onStartHabit,
    required this.categoryBadgeBuilder,
  });

  final void Function(Task task) onStartHabit;
  final Widget Function(TaskCategory category) categoryBadgeBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(activeHabitsProvider);

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(
        child: Text(
          'Не удалось загрузить привычки'.hardcoded,
          style: const TextStyle(color: AppColors.slate400),
        ),
      ),
      data: (habits) {
        final activeCount = habits.length;
        return ListView(
          padding: const EdgeInsets.only(bottom: 100),
          children: [
            ...habits.map(
              (h) => HabitCard(
                task: h.task,
                streak: h.progress.currentStreak,
                completedDays: h.progress.completedDays,
                doneToday: h.doneToday,
                onStart: () => onStartHabit(h.task),
                categoryBadge: categoryBadgeBuilder(h.task.category),
              ),
            ),
            if (activeCount < 2) ...[
              gapH8,
              _AddHabitButton(slotsLeft: 2 - activeCount),
            ],
          ],
        );
      },
    );
  }
}

class _AddHabitButton extends StatelessWidget {
  const _AddHabitButton({required this.slotsLeft});

  final int slotsLeft;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showModalBottomSheet<bool>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (_) => const HabitSelectionSheet(),
      ),
      child: Container(
        padding: const EdgeInsets.all(Sizes.p16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.green500.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_circle_outline,
              color: AppColors.green500.withValues(alpha: 0.8),
              size: 22,
            ),
            gapW8,
            Text(
              'Выбрать привычку'.hardcoded,
              style: TextStyle(
                color: AppColors.green500.withValues(alpha: 0.8),
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            gapW8,
            Text(
              '($slotsLeft из 2)',
              style: const TextStyle(color: AppColors.slate400, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
