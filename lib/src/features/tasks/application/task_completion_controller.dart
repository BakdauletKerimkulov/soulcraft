import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/tasks_repository.dart';
import '../domain/evidence_log.dart';
import '../domain/task.dart';

part 'task_completion_controller.g.dart';

/// Orchestrates server-side task completion.
///
/// Sends session evidence + answers to `completeTask` cloud function.
/// The authoritative state (coins, exp, trust, etc.) lives in Firestore
/// and is streamed to the UI via [userDocProvider].
@riverpod
class TaskCompletionController extends _$TaskCompletionController {
  @override
  FutureOr<void> build() {}

  /// Complete a task. Returns the server-computed result.
  ///
  /// For session-based tasks, forward the full [TaskSessionResult] fields.
  /// For direct completions (self-report, sensor), most fields default to 0.
  Future<CompleteTaskResult> complete({
    required Task task,
    Map<String, String> checkpointAnswers = const {},
    int sessionDurationSeconds = 0,
    int backgroundExits = 0,
    String? sessionId,
    List<EvidenceEvent> events = const [],
    double? cameraConfidence,
  }) async {
    final repo = ref.read(tasksRepositoryProvider);
    return repo.complete(
      taskId: task.id,
      date: DateTime.now(),
      checkpointAnswers: checkpointAnswers,
      sessionDurationSeconds: sessionDurationSeconds,
      backgroundExits: backgroundExits,
      sessionId: sessionId,
      events: events,
      cameraConfidence: cameraConfidence,
    );
  }
}
