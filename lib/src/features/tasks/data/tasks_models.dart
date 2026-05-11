import '../domain/task.dart';
import '../features/trust/domain/trust_score.dart';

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

class TasksAlreadyCompleted extends TasksException {
  const TasksAlreadyCompleted() : super('Already completed');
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
