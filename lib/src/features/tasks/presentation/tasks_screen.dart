import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/celebration_overlay.dart';
import '../../../common_widgets/dialogs.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../common_widgets/pill.dart';
import '../../../common_widgets/skeleton_loader.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../routing/app_router.dart';
import '../../../utils/formatters.dart';
import '../application/daily_tasks_controller.dart';
import '../data/tasks_models.dart';
import '../application/sensor_task_completer.dart';
import '../application/task_start_controller.dart';
import '../data/tasks_repository.dart';
import '../domain/task.dart';
import '../domain/task_category.dart';
import '../features/camera/presentation/camera_session_screen.dart';
import 'daily_tasks_tab.dart';
import 'group_tasks_tab.dart';
import 'habits_tab.dart';
import 'level_up_dialog.dart';

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});
  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen>
    with TickerProviderStateMixin {
  late final TabController tabs = TabController(length: 3, vsync: this);

  @override
  void dispose() {
    tabs.dispose();
    super.dispose();
  }

  void _syncCompleted(List<DailyTask> dailyTasks) {
    final controller = ref.read(tasksScreenControllerProvider.notifier);
    final serverDone = dailyTasks
        .where((dt) => dt.completed)
        .map((dt) => dt.task.id)
        .toSet();
    controller.mergeServerCompleted(serverDone);
    controller.hydrateSelfReports(dailyTasks);
  }

  Future<void> _onStartTask(Task task) async {
    final controller = ref.read(tasksScreenControllerProvider.notifier);
    final result = await controller.startTask(task);
    if (!mounted) return;

    // Handle confirm dialog — the only UI-specific step.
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
    final dailyAsync = ref.watch(dailyTasksProvider);
    final screenState = ref.watch(tasksScreenControllerProvider);

    // Activate sensor task auto-completion (steps → task done).
    ref.watch(sensorTaskCompleterProvider);

    ref.listen(dailyTasksProvider, (_, next) {
      next.whenData(_syncCompleted);
    });

    // Handle current value on first build (ref.listen only fires on changes).
    dailyAsync.whenData((data) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _syncCompleted(data);
      });
    });

    return GradientBackground(
      padding: const EdgeInsets.only(top: Sizes.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Задания'.hardcoded,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                if (!kIsWeb)
                  IconButton(
                    onPressed: () => context.push(
                      AppRoute.taskCamera,
                      extra: const CameraSessionArgs(
                        taskTitle: 'Проверка позы',
                      ),
                    ),
                    icon: const Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
            child: Text(
              'Выполняй задания и развивайся'.hardcoded,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.slate400,
                  ),
            ),
          ),
          gapH16,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: TabBar(
                controller: tabs,
                indicator: BoxDecoration(
                  color: AppColors.green500.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.slate400,
                labelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(fontSize: 14),
                tabs: [
                  Tab(text: 'Ежедневные'.hardcoded),
                  Tab(text: 'Привычки'.hardcoded),
                  Tab(text: 'Клановые'.hardcoded),
                ],
              ),
            ),
          ),
          gapH12,
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Sizes.p16),
              child: TabBarView(
                controller: tabs,
                children: [
                  dailyAsync.when(
                    loading: () => ListView(
                      children: const [
                        SkeletonCard(),
                        SkeletonCard(),
                        SkeletonCard(),
                      ],
                    ),
                    error: (e, _) => Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Не удалось загрузить задания'.hardcoded,
                            style: const TextStyle(color: AppColors.slate400),
                          ),
                          gapH12,
                          OutlinedButton(
                            onPressed: () => ref.invalidate(dailyTasksProvider),
                            child: Text('Повторить'.hardcoded),
                          ),
                        ],
                      ),
                    ),
                    data: (dailyTasks) {
                      final tasks = dailyTasks.map((dt) => dt.task).toList();

                      return DailyTasksTab(
                        tasks: tasks,
                        completedIds: screenState.completedIds,
                        onStartTask: _onStartTask,
                        onStepsTaskCompleted: _onStartTask,
                        categoryBadgeBuilder: (cat) =>
                            CategoryBadge(category: cat),
                        selfReportCounts: screenState.selfReportCounts,
                      );
                    },
                  ),
                  HabitsTab(
                    onStartHabit: _onStartTask,
                    categoryBadgeBuilder: (cat) =>
                        CategoryBadge(category: cat),
                  ),
                  const GroupTasksTab(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Colored pill badge showing the task category label.
class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category});

  final TaskCategory category;

  @override
  Widget build(BuildContext context) {
    return Pill(
      bg: category.bgColor,
      border: category.textColor.withValues(alpha: 0.3),
      padding: const EdgeInsets.symmetric(horizontal: Sizes.p8, vertical: 3),
      child: Text(
        category.label,
        style: TextStyle(color: category.textColor, fontSize: 11),
      ),
    );
  }
}
