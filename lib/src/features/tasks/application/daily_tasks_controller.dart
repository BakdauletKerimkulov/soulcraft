import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/logging/app_logger.dart';
import '../data/tasks_repository.dart';
import '../domain/task_catalog.dart';

part 'daily_tasks_controller.g.dart';

final _log = AppLogger('DailyTasks');

/// Loads today's personalised daily tasks from the server.
///
/// `keepAlive` — daily tasks persist across tab switches. The CF call
/// can take 1-3s; autoDispose would cancel it if the user switches tabs
/// before it returns.
///
/// Call `ref.invalidate(dailyTasksProvider)` to force a refresh.
@Riverpod(keepAlive: true)
Future<List<DailyTask>> dailyTasks(Ref ref) async {
  final repo = ref.watch(tasksRepositoryProvider);
  try {
    return await repo.loadToday();
  } on TasksUnauthenticated {
    rethrow;
  } catch (e) {
    _log.warning('failed, using local catalog fallback', error: e);
    return getDailyTasks()
        .map((t) => DailyTask(task: t))
        .toList();
  }
}
