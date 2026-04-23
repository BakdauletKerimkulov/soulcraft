import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/task.dart';

part 'trust_score.freezed.dart';
part 'trust_score.g.dart';

/// User's trust score — internal metric of how trustworthy their task completions are.
///
/// Score range: 0.0 (no trust) to 1.0 (fully trusted).
/// Starts at 0.5 for new users.
///
/// Affects:
/// - Verification strictness (high trust → softer checks, low trust → stricter)
/// - Arena/competitive reward multiplier
/// - Which verification capabilities are required vs optional
@freezed
abstract class TrustScore with _$TrustScore {
  const TrustScore._();

  const factory TrustScore({
    /// Current score 0.0–1.0.
    @Default(0.5) double score,

    /// Total tasks completed (for weighting).
    @Default(0) int totalCompleted,

    /// Suspicious events count.
    @Default(0) int flagCount,

    /// Last updated timestamp.
    DateTime? lastUpdated,

    /// History of recent signals (last 50).
    @Default([]) List<TrustSignal> recentSignals,
  }) = _TrustScore;

  /// Trust level bucket.
  TrustLevel get level {
    if (score >= 0.8) return TrustLevel.high;
    if (score >= 0.5) return TrustLevel.medium;
    if (score >= 0.3) return TrustLevel.low;
    return TrustLevel.suspicious;
  }

  /// Effective verification level: trust score can upgrade or downgrade.
  VerificationLevel effectiveLevel(VerificationLevel base) {
    switch (level) {
      case TrustLevel.high:
        // Downgrade strictness for trusted users
        if (base == VerificationLevel.strict) return VerificationLevel.enhanced;
        return base;
      case TrustLevel.medium:
        return base;
      case TrustLevel.low:
        // Upgrade strictness for untrusted users
        if (base == VerificationLevel.basic) return VerificationLevel.enhanced;
        return base;
      case TrustLevel.suspicious:
        return VerificationLevel.strict; // Always strict
    }
  }

  /// Whether to add extra checkpoints for this user.
  bool get requireExtraCheckpoints => score < 0.4;

  /// Whether to require camera even if task doesn't normally need it.
  bool get forceCamera => score < 0.2;

  /// Reward multiplier based on trust (arena mode).
  double get rewardMultiplier {
    if (score >= 0.8) return 1.2; // Bonus for trusted users
    if (score >= 0.5) return 1.0;
    if (score >= 0.3) return 0.8;
    return 0.5; // Halved rewards for suspicious
  }

  factory TrustScore.fromJson(Map<String, dynamic> json) =>
      _$TrustScoreFromJson(json);
}

enum TrustLevel { high, medium, low, suspicious }

/// A single trust signal — positive or negative event.
@freezed
abstract class TrustSignal with _$TrustSignal {
  const factory TrustSignal({
    required String type,
    required double delta, // positive = trust up, negative = trust down
    required DateTime timestamp,
    String? taskId,
    String? reason,
  }) = _TrustSignal;

  factory TrustSignal.fromJson(Map<String, dynamic> json) =>
      _$TrustSignalFromJson(json);
}

// ── Trust Score Calculator ──

/// Computes trust score updates based on user behavior.
class TrustScoreCalculator {
  const TrustScoreCalculator();

  /// Update score after a task completion.
  TrustScore onTaskCompleted(TrustScore current, TaskCompletionEvent event) {
    double delta = 0;

    // Positive signals
    if (event.completedNormally) delta += 0.01;
    if (event.passedAllCheckpoints) delta += 0.005;
    if (event.sessionDurationReasonable) delta += 0.005;

    // Negative signals
    if (event.tooFast) delta -= 0.05; // Suspiciously fast
    if (event.duplicateAnswer) delta -= 0.03;
    if (event.manyBackgroundExits) delta -= 0.02;
    if (event.cancelledThenRetried) delta -= 0.01;

    final signal = TrustSignal(
      type: delta >= 0 ? 'completion_positive' : 'completion_negative',
      delta: delta,
      timestamp: DateTime.now(),
      taskId: event.taskId,
      reason: event.tooFast
          ? 'too_fast'
          : event.duplicateAnswer
              ? 'duplicate_answer'
              : 'normal',
    );

    final newScore = (current.score + delta).clamp(0.0, 1.0);
    final signals = [signal, ...current.recentSignals.take(49)];

    return current.copyWith(
      score: newScore,
      totalCompleted: current.totalCompleted + 1,
      flagCount:
          current.flagCount + (delta < -0.02 ? 1 : 0),
      lastUpdated: DateTime.now(),
      recentSignals: signals,
    );
  }

  /// Decay trust score slightly over time (call daily).
  TrustScore dailyDecay(TrustScore current) {
    // Slowly drift toward 0.5 (neutral)
    final diff = current.score - 0.5;
    final newScore = current.score - (diff * 0.02); // 2% decay toward neutral
    return current.copyWith(score: newScore.clamp(0.0, 1.0));
  }
}

/// Event data passed to TrustScoreCalculator.
class TaskCompletionEvent {
  final String taskId;
  final bool completedNormally;
  final bool passedAllCheckpoints;
  final bool sessionDurationReasonable;
  final bool tooFast; // completed in <20% of expected time
  final bool duplicateAnswer; // same text as previous
  final bool manyBackgroundExits; // >50% of allowed exits used
  final bool cancelledThenRetried; // cancelled and retried within 30s

  const TaskCompletionEvent({
    required this.taskId,
    this.completedNormally = true,
    this.passedAllCheckpoints = true,
    this.sessionDurationReasonable = true,
    this.tooFast = false,
    this.duplicateAnswer = false,
    this.manyBackgroundExits = false,
    this.cancelledThenRetried = false,
  });
}
