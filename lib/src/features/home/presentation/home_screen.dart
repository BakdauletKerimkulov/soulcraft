import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/dialogs.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/stat_card.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../utils/formatters.dart';
import '../../tasks/application/daily_tasks_controller.dart';
import '../../tasks/application/task_start_controller.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/level_up_dialog.dart';
import '../../user/application/user_doc_sync_service.dart';
import 'widgets/home_profile_card.dart';
import 'widgets/home_quest_card.dart';
import 'widgets/home_quick_action_card.dart';
import 'widgets/home_ranking_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  static const _h = EdgeInsets.symmetric(horizontal: Sizes.p16);

  Future<void> _startTask(Task task) async {
    final controller = ref.read(tasksScreenControllerProvider.notifier);
    final result = await controller.startTask(task);
    if (!mounted) return;

    if (result is TaskStartNeedsConfirm) {
      final ok = await showConfirmDialog(context, task.title, result.prompt);
      if (!ok || !mounted) return;
      final completeResult = await controller.confirmAndComplete(result.task);
      if (mounted) _handleResult(completeResult);
      return;
    }
    _handleResult(result);
  }

  void _handleResult(TaskStartResult result) {
    switch (result) {
      case TaskStartCompleted(:final result):
        showSnack(context, result.snackMessage);
        if (result.levelUp) {
          showLevelUpDialog(
            context,
            newLevel: result.newLevel,
            statBoosted: result.statBoosted,
          );
        }
      case TaskStartTapAccepted(:final count, :final target, :final icon):
        showSnack(context, '${icon ?? "💧"} $count / $target');
      case TaskStartCooldown(:final remainingSeconds):
        showSnack(
          context,
          'Ещё рано — подожди ${formatCooldown(remainingSeconds)}'.hardcoded,
        );
      case TaskStartError(:final message, :final alreadyExists):
        if (!alreadyExists) showSnack(context, message.hardcoded);
      case TaskStartCancelled() || TaskStartNeedsConfirm():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = ref.watch(userDocProvider).valueOrNull?.character;
    if (c == null) return const SizedBox.shrink();

    final dailyAsync = ref.watch(dailyTasksProvider);
    final quests = dailyAsync.valueOrNull
            ?.where((dt) => !dt.completed)
            .take(3)
            .map((dt) => dt.task)
            .toList() ??
        const [];

    return GradientBackground(
      padding: const EdgeInsets.only(top: Sizes.p16),
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: _h,
              child: HomeProfileCard(
                name: c.name,
                level: c.level,
                exp: c.exp,
                expToNext: c.expToNext,
                expProgress: c.expProgress,
                avatarEmoji: c.avatarEmoji,
                onTap: () => context.go('/character'),
              ),
            ),
            gapH12,
            Padding(
              padding: _h,
              child: Row(
                children: [
                  Expanded(
                    child: StatCard(
                      icon: Icons.local_fire_department,
                      iconColor: AppColors.orange400,
                      value: '0',
                      label: 'Day Streak'.hardcoded,
                    ),
                  ),
                  gapW12,
                  Expanded(
                    child: StatCard(
                      icon: Icons.monetization_on,
                      iconColor: AppColors.yellow400,
                      value: '${c.coins}',
                      label: 'Coins'.hardcoded,
                    ),
                  ),
                ],
              ),
            ),
            gapH12,
            const Padding(padding: _h, child: HomeRankingCard()),
            gapH24,
            Padding(
              padding: _h,
              child: Text(
                'Quick Actions'.hardcoded,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            gapH12,
            SizedBox(
              height: 140,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: _h,
                children: [
                  HomeQuickActionCard(
                    icon: Icons.self_improvement,
                    iconColor: AppColors.yellow400,
                    title: 'Медитация'.hardcoded,
                    subtitle: '10 мин'.hardcoded,
                    onTap: () => context.go('/tasks'),
                  ),
                  gapW12,
                  HomeQuickActionCard(
                    icon: Icons.monitor_heart,
                    iconColor: AppColors.green500,
                    title: 'Осанка'.hardcoded,
                    subtitle: '2 мин'.hardcoded,
                    onTap: () => context.go('/tasks'),
                  ),
                  gapW12,
                  HomeQuickActionCard(
                    icon: Icons.fitness_center,
                    iconColor: AppColors.purple400,
                    title: 'Тренировка'.hardcoded,
                    subtitle: '15 мин'.hardcoded,
                    onTap: () => context.go('/tasks'),
                  ),
                ],
              ),
            ),
            gapH24,
            Padding(
              padding: _h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Active Quests'.hardcoded,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.go('/tasks'),
                    child: Row(
                      children: [
                        Text(
                          'See all'.hardcoded,
                          style: const TextStyle(
                            color: AppColors.purple400,
                            fontSize: 14,
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          color: AppColors.purple400,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            gapH12,
            ...quests.map(
              (t) => Padding(
                padding: const EdgeInsets.only(
                  left: Sizes.p16,
                  right: Sizes.p16,
                  bottom: Sizes.p8,
                ),
                child: HomeQuestCard(
                  task: t,
                  onStart: () => _startTask(t),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
