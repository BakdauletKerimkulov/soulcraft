import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_providers.dart';
import '../domain/evidence_log.dart';
import '../domain/task.dart';
import '../domain/task_catalog.dart';
import '../domain/task_category.dart';
import '../features/trust/domain/trust_score.dart';

part 'tasks_repository.g.dart';

// ── Daily task status ──

enum DailyTaskStatus {
  pending,
  completed,
  expired;

  static DailyTaskStatus fromString(String raw) => switch (raw) {
        'completed' => completed,
        'expired' => expired,
        _ => pending,
      };
}

// ── Daily task model ──

class DailyTask {
  final Task task;
  final DailyTaskStatus status;

  const DailyTask({required this.task, this.status = DailyTaskStatus.pending});

  bool get completed => status == DailyTaskStatus.completed;
}

// ── Completion result ──

class CompleteTaskResult {
  final int earnedCoins;
  final int earnedExp;
  final int newLevel;
  final int newExp;
  final int newCoins;
  final Map<String, int> newStats;
  final double confidence;
  final double trustDelta;
  final TrustScore trustScore;
  final double trustMultiplier;
  final double rewardMultiplier;
  final bool levelUp;
  final String? statBoosted;
  final String? sessionId;

  const CompleteTaskResult({
    required this.earnedCoins,
    required this.earnedExp,
    required this.newLevel,
    required this.newExp,
    required this.newCoins,
    required this.newStats,
    required this.confidence,
    required this.trustDelta,
    required this.trustScore,
    required this.trustMultiplier,
    required this.rewardMultiplier,
    required this.levelUp,
    required this.statBoosted,
    required this.sessionId,
  });

  factory CompleteTaskResult.fromJson(Map<String, dynamic> json) {
    return CompleteTaskResult(
      earnedCoins: (json['earnedCoins'] as num?)?.toInt() ?? 0,
      earnedExp: (json['earnedExp'] as num?)?.toInt() ?? 0,
      newLevel: (json['newLevel'] as num?)?.toInt() ?? 1,
      newExp: (json['newExp'] as num?)?.toInt() ?? 0,
      newCoins: (json['newCoins'] as num?)?.toInt() ?? 0,
      newStats: Map<String, int>.from(
        (json['newStats'] as Map?)?.map(
              (k, v) => MapEntry(k.toString(), (v as num).toInt()),
            ) ??
            const {},
      ),
      confidence: (json['confidence'] as num?)?.toDouble() ?? 1.0,
      trustDelta: (json['trustDelta'] as num?)?.toDouble() ?? 0.0,
      // Server returns full object {score, totalCompleted, ...}.
      trustScore: json['trustScore'] is Map
          ? TrustScore.fromJson(
              Map<String, dynamic>.from(json['trustScore'] as Map))
          : const TrustScore(),
      trustMultiplier: (json['trustMultiplier'] as num?)?.toDouble() ?? 1.0,
      rewardMultiplier: (json['rewardMultiplier'] as num?)?.toDouble() ?? 1.0,
      levelUp: json['levelUp'] == true,
      statBoosted: json['statBoosted'] as String?,
      sessionId: json['sessionId'] as String?,
    );
  }
}

// ── Domain exceptions ──

sealed class TasksException implements Exception {
  const TasksException(this.message);
  final String message;

  @override
  String toString() => message;
}

class TasksUnauthenticated extends TasksException {
  const TasksUnauthenticated() : super('Not authenticated');
}

class TasksQuotaExceeded extends TasksException {
  const TasksQuotaExceeded() : super('Quota exceeded, try later');
}

class TasksNetworkError extends TasksException {
  const TasksNetworkError(super.message);
}

class TasksServerError extends TasksException {
  const TasksServerError(super.message);
}

// ── Repository ──

/// Unified repository for daily task operations: loading and completion.
///
/// **Loading strategy (Firestore-first):**
/// 1. Read `/users/{uid}/dailyTasks/{today}` from Firestore cache (free).
/// 2. If cache hit → parse and return immediately.
/// 3. Try Firestore server if cache missed.
/// 4. If document doesn't exist → call `generateDailyTasks` CF to create it.
///
/// **Verification config** comes from the server response.
/// Local `task_catalog.dart` is only used as offline fallback.
class TasksRepository {
  TasksRepository({
    required this.uid,
    required this.functions,
    required this.firestore,
  });

  /// UID прибит к экземпляру — на logout провайдер пересоздаёт репо.
  final String uid;
  final FirebaseFunctions functions;
  final FirebaseFirestore firestore;

  // ── Load today's tasks ──

  Future<List<DailyTask>> loadToday() async {
    final today = _todayDate();
    final docRef = firestore
        .collection('users')
        .doc(uid)
        .collection('dailyTasks')
        .doc(today);

    // 1. Try Firestore cache first (instant, free).
    try {
      final cached = await docRef.get(const GetOptions(source: Source.cache));
      if (cached.exists) {
        return _parseTasks(cached.data()!['tasks'] as List? ?? []);
      }
    } on FirebaseException {
      // No cache — expected on first load.
    }

    // 2. Try Firestore server (cheap read, may already be generated by cron).
    try {
      final snap = await docRef.get(const GetOptions(source: Source.server));
      if (snap.exists) {
        return _parseTasks(snap.data()!['tasks'] as List? ?? []);
      }
    } on FirebaseException catch (e) {
      debugPrint('tasks_repo: Firestore read failed ($e), trying CF');
    }

    // 3. Not generated yet → call CF to create.
    try {
      final result = await functions
          .httpsCallable('generateDailyTasks')
          .call<Map<Object?, Object?>>({
        'date': today,
        'timezone': DateTime.now().timeZoneName,
      });

      final data = Map<String, dynamic>.from(result.data);
      return _parseTasks(data['tasks'] as List? ?? []);
    } on FirebaseFunctionsException catch (e) {
      throw _mapFunctionsError(e);
    }
  }

  // ── Complete a task ──

  Future<CompleteTaskResult> complete({
    required String taskId,
    required DateTime date,
    Map<String, String> checkpointAnswers = const {},
    int sessionDurationSeconds = 0,
    int backgroundExits = 0,
    String? sessionId,
    List<EvidenceEvent> events = const [],
  }) async {
    final payload = <String, dynamic>{
      'taskId': taskId,
      'date': _formatDate(date),
      'checkpointAnswers': checkpointAnswers,
      'sessionDurationSeconds': sessionDurationSeconds,
      'backgroundExits': backgroundExits,
      'events': events.map(_eventToJson).toList(),
      if (sessionId != null) 'sessionId': sessionId,
    };

    try {
      final response = await functions
          .httpsCallable('completeTask')
          .call<Map<Object?, Object?>>(payload);
      return CompleteTaskResult.fromJson(
        Map<String, dynamic>.from(response.data),
      );
    } on FirebaseFunctionsException catch (e) {
      throw _mapFunctionsError(e);
    }
  }

  // ── Parsing ──

  List<DailyTask> _parseTasks(List<dynamic> rawTasks) {
    return rawTasks.whereType<Map>().map((m) {
      final entry = Map<String, dynamic>.from(m);
      final status = DailyTaskStatus.fromString(
        entry['status'] as String? ?? 'pending',
      );

      final verification = _resolveVerification(entry);
      final task = _buildTask(entry, verification);
      return DailyTask(task: task, status: status);
    }).toList();
  }

  /// Server includes full verification config → use it.
  /// Else fall back to local catalog (legacy CF responses).
  // TODO(migration): Remove findTask fallback after 2026-07.
  //  Server returns full verification since 2026-04-23.
  Verification _resolveVerification(Map<String, dynamic> entry) {
    final serverVerification = entry['verification'] as Map?;
    if (serverVerification != null) {
      return Verification.fromJson(
        Map<String, dynamic>.from(serverVerification),
      );
    }

    final taskId = entry['taskId'] as String? ?? '';
    final catalogTask = findTask(taskId);
    if (catalogTask != null) return catalogTask.verification;

    return Verification.passive(
      level: VerificationLevel.basic,
      duration: 0,
      selfReportConfig: SelfReportConfig(
        prompt: (entry['title'] as String?) ?? '',
      ),
    );
  }

  static Task _buildTask(
    Map<String, dynamic> entry,
    Verification verification,
  ) {
    return Task(
      id: entry['taskId'] as String? ?? '',
      title: (entry['title'] as String?) ?? '',
      description: entry['description'] as String?,
      category: _parseCategory(entry['category'] as String? ?? ''),
      rewardCoins: (entry['rewardCoins'] as num?)?.toInt() ?? 0,
      rewardExp: (entry['rewardExp'] as num?)?.toInt() ?? 0,
      icon: entry['icon'] as String?,
      verification: verification,
    );
  }

  // ── Helpers ──

  static TaskCategory _parseCategory(String raw) {
    return TaskCategory.values.asNameMap()[raw] ?? TaskCategory.focus;
  }

  static TasksException _mapFunctionsError(FirebaseFunctionsException e) {
    return switch (e.code) {
      'unauthenticated' || 'permission-denied' =>
        const TasksUnauthenticated(),
      'resource-exhausted' => const TasksQuotaExceeded(),
      'deadline-exceeded' || 'unavailable' =>
        TasksNetworkError(e.message ?? 'Request timed out'),
      _ => TasksServerError(e.message ?? 'Unknown error'),
    };
  }

  static String _todayDate() => _formatDate(DateTime.now());

  static String _formatDate(DateTime d) {
    final local = d.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  static Map<String, dynamic> _eventToJson(EvidenceEvent e) => {
        'type': e.type.name,
        'timestamp': e.timestamp.toUtc().toIso8601String(),
        'metadata': e.metadata,
      };
}

/// Scoped to the current user — recreated on login/logout.
///
/// Throws if no user is signed in. Consumers should only access this
/// provider when the app is in an authenticated phase.
@Riverpod(keepAlive: true)
TasksRepository tasksRepository(Ref ref) {
  final user = ref.watch(authStateChangesProvider).valueOrNull;
  if (user == null) throw const TasksUnauthenticated();

  return TasksRepository(
    uid: user.uid,
    functions: FirebaseFunctions.instanceFor(region: 'asia-south1'),
    firestore: FirebaseFirestore.instance,
  );
}
