import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/celebration_overlay.dart';
import '../../../common_widgets/dialogs.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../constants/app_sizes.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../utils/formatters.dart';
import '../../tasks/application/daily_tasks_controller.dart';
import '../../tasks/application/task_start_controller.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/level_up_dialog.dart';
import '../../user/application/user_doc_sync_service.dart';
import 'widgets/home_profile_card.dart';
import 'widgets/home_quests_section.dart';
import 'widgets/home_quick_actions_section.dart';
import 'widgets/home_ranking_card.dart';
import 'widgets/home_stats_row.dart';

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
        CelebrationOverlay.show(context);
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
            Padding(padding: _h, child: HomeStatsRow(coins: c.coins)),
            gapH12,
            const Padding(padding: _h, child: HomeRankingCard()),
            gapH24,
            const HomeQuickActionsSection(),
            gapH24,
            HomeQuestsSection(quests: quests, onStartTask: _startTask),
          ],
        ),
      ),
    );
  }
}
