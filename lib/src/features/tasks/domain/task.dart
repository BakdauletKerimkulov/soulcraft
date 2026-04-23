// ── Task Verification System v4 ──
//
// Two-axis classification:
//   VerificationType — HOW the task is verified (passive / camera / interaction / hybrid)
//   VerificationLevel — HOW STRICTLY (basic / enhanced / strict)
//
// Each task declares a type + level. The type determines which engine runs
// the session (session engine, camera engine, input engine, or combined).
// The level (adjusted by TrustScore) controls strictness parameters.

import 'package:freezed_annotation/freezed_annotation.dart';

import '../features/checkpoint/domain/checkpoint_type.dart';
import 'task_category.dart';
import 'task_frequency.dart';

part 'task.freezed.dart';
part 'task.g.dart';

// ── Enums ──

/// Base strictness level (adjusted per user by TrustScore).
enum VerificationLevel {
  basic(maxBgSeconds: 15, maxBgExits: 3),
  enhanced(maxBgSeconds: 10, maxBgExits: 2),
  strict(maxBgSeconds: 5, maxBgExits: 1);

  const VerificationLevel({required this.maxBgSeconds, required this.maxBgExits});

  /// Default max seconds in background before confidence penalty.
  final int maxBgSeconds;

  /// Default max allowed background exits before task fails.
  final int maxBgExits;
}

// ── Checkpoint ──

@freezed
abstract class SessionCheckpoint with _$SessionCheckpoint {
  @Assert('atProgress == null || (atProgress >= 0 && atProgress <= 1)')
  const factory SessionCheckpoint({
    required String id,
    required CheckpointType type,

    /// When to show (fraction 0.0–1.0). Null = standalone (interaction-only).
    double? atProgress,

    /// Prompt text shown to user.
    required String prompt,
  }) = _SessionCheckpoint;

  factory SessionCheckpoint.fromJson(Map<String, dynamic> json) =>
      _$SessionCheckpointFromJson(json);
}

// ── Sensor Config ──

@freezed
abstract class SensorConfig with _$SensorConfig {
  const factory SensorConfig({
    /// 'steps' | 'sleep' | 'heartRate'
    required String metric,
    required int target,
    @Default(0) int checkIntervalMinutes,
  }) = _SensorConfig;

  factory SensorConfig.fromJson(Map<String, dynamic> json) =>
      _$SensorConfigFromJson(json);
}

// ── Self-Report Config ──

@freezed
abstract class SelfReportConfig with _$SelfReportConfig {
  const factory SelfReportConfig({
    @Default(0) int cooldownSeconds,
    @Default(0.5) double trustWeight,
    required String prompt,
    @Default(1) int targetCount,
  }) = _SelfReportConfig;

  factory SelfReportConfig.fromJson(Map<String, dynamic> json) =>
      _$SelfReportConfigFromJson(json);
}

// ── AI Validation Config ──

@freezed
abstract class AiValidationConfig with _$AiValidationConfig {
  const factory AiValidationConfig({
    required String systemPrompt,
    @Default(10) int minTextLength,
    int? expectedItemCount,
    @Default(false) bool askFollowUp,
  }) = _AiValidationConfig;

  factory AiValidationConfig.fromJson(Map<String, dynamic> json) =>
      _$AiValidationConfigFromJson(json);
}

// ── Verification (freezed sealed class) ──

@Freezed(unionKey: 'type')
sealed class Verification with _$Verification {
  /// Session engine: timer, app focus, audio, sensor, self-report.
  @FreezedUnionValue('passive')
  const factory Verification.passive({
    required VerificationLevel level,
    @Default([]) List<SessionCheckpoint> checkpoints,
    required int duration,
    int? maxBgSeconds,
    int? maxBgExits,
    @Default(false) bool hasAudio,
    SensorConfig? sensorConfig,
    SelfReportConfig? selfReportConfig,
  }) = PassiveVerification;

  /// Camera engine: pose detection, hold timer, retry logic.
  @FreezedUnionValue('camera')
  const factory Verification.camera({
    required VerificationLevel level,
    @Default([]) List<SessionCheckpoint> checkpoints,
    required int holdDuration,
    @Default(3) int maxRetries,
    @Default(true) bool useFrontCamera,
  }) = CameraVerification;

  /// Input engine: text entry, photo upload, AI validation.
  @FreezedUnionValue('interaction')
  const factory Verification.interaction({
    required VerificationLevel level,
    @Default([]) List<SessionCheckpoint> checkpoints,
    int? timerDuration,
    @Default(false) bool trackAppFocus,
    AiValidationConfig? aiConfig,
    @Default(false) bool requiresMedia,
  }) = InteractionVerification;

  /// Combined engines: timer + camera/input + AI.
  @FreezedUnionValue('hybrid')
  const factory Verification.hybrid({
    required VerificationLevel level,
    @Default([]) List<SessionCheckpoint> checkpoints,
    required int duration,
    int? maxBgSeconds,
    int? maxBgExits,
    AiValidationConfig? aiConfig,
    @Default(false) bool includesCamera,
  }) = HybridVerification;

  const Verification._();

  factory Verification.fromJson(Map<String, dynamic> json) =>
      _$VerificationFromJson(json);

  /// Duration in seconds (null = interaction-only, no timer).
  int? get durationSeconds => switch (this) {
        PassiveVerification(:final duration) => duration,
        CameraVerification(:final holdDuration) => holdDuration,
        InteractionVerification(:final timerDuration) => timerDuration,
        HybridVerification(:final duration) => duration,
      };

  /// Max allowed background exits before task fails.
  /// Falls back to [VerificationLevel] default.
  int get maxBackgroundExits => switch (this) {
        PassiveVerification(:final maxBgExits) => maxBgExits ?? level.maxBgExits,
        HybridVerification(:final maxBgExits) => maxBgExits ?? level.maxBgExits,
        _ => level.maxBgExits,
      };

  /// Max seconds in background before confidence penalty.
  /// Falls back to [VerificationLevel] default.
  int get maxBackgroundSeconds => switch (this) {
        PassiveVerification(:final maxBgSeconds) => maxBgSeconds ?? level.maxBgSeconds,
        HybridVerification(:final maxBgSeconds) => maxBgSeconds ?? level.maxBgSeconds,
        _ => level.maxBgSeconds,
      };
}

// ── Task Model ──

@freezed
abstract class Task with _$Task {
  const factory Task({
    required String id,
    required String title,
    String? description,
    required TaskCategory category,
    required int rewardCoins,
    required int rewardExp,
    required Verification verification,
    @Default(TaskFrequency.daily) TaskFrequency frequency,
    String? icon,
    int? habitTarget,
  }) = _Task;

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
}

// ── User Progress ──

@freezed
abstract class TaskProgress with _$TaskProgress {
  const factory TaskProgress({
    required String taskId,
    @Default(false) bool completed,
    DateTime? completedAt,
    @Default(0) int currentStreak,
    String? lastDoneDate,
    @Default({}) Map<String, String> checkpointAnswers,
  }) = _TaskProgress;

  factory TaskProgress.fromJson(Map<String, dynamic> json) =>
      _$TaskProgressFromJson(json);
}
