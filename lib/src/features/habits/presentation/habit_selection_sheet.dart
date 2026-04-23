import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../application/habit_selection_controller.dart';
import '../data/habit_suggestion.dart';

/// Bottom sheet — 4 suggestions from the `suggestHabits` CF, tap to
/// activate. Network calls live in [habitSuggestionsProvider] /
/// [habitActivationProvider].
class HabitSelectionSheet extends ConsumerWidget {
  const HabitSelectionSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(habitSuggestionsProvider);

    // Pop the sheet when activation succeeds.
    ref.listen(habitActivationProvider, (_, next) {
      next.whenOrNull(
        data: (taskId) {
          if (taskId != null && context.mounted) {
            Navigator.of(context).pop(true);
          }
        },
        error: (e, _) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Не удалось активировать привычку'.hardcoded),
                backgroundColor: AppColors.red400,
              ),
            );
            ref.read(habitActivationProvider.notifier).reset();
          }
        },
      );
    });

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0F0F23),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(
        Sizes.p16,
        Sizes.p8,
        Sizes.p16,
        Sizes.p32,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SheetHandle(),
          gapH16,
          Text(
            'Выбери привычку'.hardcoded,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          gapH4,
          Text(
            'Подобраны на основе твоего профиля'.hardcoded,
            style: const TextStyle(color: AppColors.slate400, fontSize: 13),
          ),
          gapH16,
          async.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(Sizes.p32),
              child: CircularProgressIndicator(),
            ),
            error: (_, __) => Padding(
              padding: const EdgeInsets.all(Sizes.p32),
              child: Text(
                'Не удалось загрузить предложения'.hardcoded,
                style: const TextStyle(color: AppColors.red400),
              ),
            ),
            data: (suggestions) {
              if (suggestions.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(Sizes.p32),
                  child: Text(
                    'Все привычки уже выбраны!'.hardcoded,
                    style: const TextStyle(color: AppColors.slate400),
                  ),
                );
              }
              return Column(
                children: suggestions
                    .map((h) => _SuggestionCard(habit: h))
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _SuggestionCard extends ConsumerWidget {
  const _SuggestionCard({required this.habit});

  final HabitSuggestion habit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activation = ref.watch(habitActivationProvider);
    final activatingId = activation.valueOrNull;
    final isActivating = activatingId == habit.taskId;
    final anyActivating = activation.isLoading;

    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p8),
      child: GestureDetector(
        onTap: anyActivating
            ? null
            : () => ref
                .read(habitActivationProvider.notifier)
                .activate(habit),
        child: Container(
          padding: const EdgeInsets.all(Sizes.p16),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A2E),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Row(
            children: [
              _HabitIcon(emoji: habit.icon ?? '🔄'),
              gapW12,
              Expanded(child: _HabitInfo(habit: habit)),
              gapW8,
              if (isActivating)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else
                const Icon(
                  Icons.add_circle_outline,
                  color: AppColors.green500,
                  size: 24,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HabitIcon extends StatelessWidget {
  const _HabitIcon({required this.emoji});
  final String emoji;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(Sizes.p12),
      ),
      child: Center(
        child: Text(emoji, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}

class _HabitInfo extends StatelessWidget {
  const _HabitInfo({required this.habit});
  final HabitSuggestion habit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          habit.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (habit.description.isNotEmpty) ...[
          gapH4,
          Text(
            habit.description,
            style: const TextStyle(color: AppColors.slate400, fontSize: 12),
          ),
        ],
        gapH4,
        Row(
          children: [
            Text(
              '${habit.habitTarget} дней',
              style: const TextStyle(color: AppColors.purple300, fontSize: 11),
            ),
            gapW8,
            Text(
              '+${habit.rewardCoins} 🪙',
              style: const TextStyle(color: AppColors.yellow400, fontSize: 11),
            ),
            gapW8,
            Text(
              '+${habit.rewardExp} XP',
              style: const TextStyle(color: AppColors.green500, fontSize: 11),
            ),
          ],
        ),
      ],
    );
  }
}
