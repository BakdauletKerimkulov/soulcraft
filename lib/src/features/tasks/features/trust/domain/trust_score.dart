import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/json/timestamp_converter.dart';
import '../../../domain/task.dart';

part 'trust_score.freezed.dart';
part 'trust_score.g.dart';

/// User's trust score — read-only on the client.
///
/// Source of truth: `/users/{uid}.trustScore`, updated by Cloud Functions.
/// Client uses this to adapt verification strictness and display trust UI.
@freezed
abstract class TrustScore with _$TrustScore {
  const TrustScore._();

  const factory TrustScore({
    @Default(0.5) double score,
    @Default(0) int totalCompleted,
    @Default(0) int flagCount,
    @NullableTimestampConverter() DateTime? lastUpdated,
    @Default([]) List<TrustSignal> recentSignals,
  }) = _TrustScore;

  factory TrustScore.fromJson(Map<String, dynamic> json) =>
      _$TrustScoreFromJson(json);

  // ── Derived getters ──

  TrustLevel get level {
    if (score >= 0.8) return TrustLevel.high;
    if (score >= 0.5) return TrustLevel.medium;
    if (score >= 0.3) return TrustLevel.low;
    return TrustLevel.suspicious;
  }

  VerificationLevel effectiveLevel(VerificationLevel base) {
    return switch (level) {
      TrustLevel.high => base == VerificationLevel.strict
          ? VerificationLevel.enhanced
          : base,
      TrustLevel.medium => base,
      TrustLevel.low => base == VerificationLevel.basic
          ? VerificationLevel.enhanced
          : base,
      TrustLevel.suspicious => VerificationLevel.strict,
    };
  }

  bool get requireExtraCheckpoints => score < 0.4;
  bool get forceCamera => score < 0.2;

  /// Display-only reward multiplier. Actual rewards computed server-side.
  double get rewardMultiplier {
    if (score >= 0.8) return 1.2;
    if (score >= 0.5) return 1.0;
    if (score >= 0.3) return 0.8;
    return 0.5;
  }
}

enum TrustLevel { high, medium, low, suspicious }

@freezed
abstract class TrustSignal with _$TrustSignal {
  const factory TrustSignal({
    required String type,
    required double delta,
    @NullableTimestampConverter() DateTime? timestamp,
    String? taskId,
    String? reason,
  }) = _TrustSignal;

  factory TrustSignal.fromJson(Map<String, dynamic> json) =>
      _$TrustSignalFromJson(json);
}
