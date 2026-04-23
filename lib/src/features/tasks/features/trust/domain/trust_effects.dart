import '../../checkpoint/domain/checkpoint_type.dart';
import '../../../domain/task.dart';
import 'trust_score.dart';

/// Adjusts a [Verification] configuration based on the user's [TrustScore].
///
/// Effects:
/// - **Tightens background-exit tolerance** via [TrustScore.effectiveLevel]:
///     strict → 1, enhanced → 2, basic → 3.
///   Only applied when stricter than the base config.
/// - **Injects a selfie checkpoint at session start** when
///   [TrustScore.forceCamera] is true and the task is not already
///   camera-based. Fires on the first tick for timed sessions and is the
///   first prompt for interaction-only sessions.
/// - **Injects a mid-session tap checkpoint** when
///   [TrustScore.requireExtraCheckpoints] is true and the verification
///   does not already have a checkpoint near 0.5 progress.
///
/// Pure function — safe to call many times (idempotent: re-applying with
/// the same trust does not duplicate checkpoints).
Verification applyTrustEffects(Verification v, TrustScore trust) {
  final effLevel = trust.effectiveLevel(v.level);
  final maxExitsForLevel = switch (effLevel) {
    VerificationLevel.strict => 1,
    VerificationLevel.enhanced => 2,
    VerificationLevel.basic => 3,
  };

  // ── Force camera: selfie at start (non-camera tasks only) ──
  const forceCameraId = 'trust_force_camera';
  final hasForceCamera =
      v.checkpoints.any((c) => c.id == forceCameraId);
  final needsForceCamera =
      trust.forceCamera && v is! CameraVerification && !hasForceCamera;

  const forceCameraCheckpoint = SessionCheckpoint(
    id: forceCameraId,
    type: CheckpointType.photo,
    atProgress: 0.0,
    prompt: 'Сделай селфи, чтобы подтвердить, что это ты',
  );

  // ── Mid-session tap for low-trust users ──
  const midTapId = 'trust_mid_tap';
  final hasMidId = v.checkpoints.any((c) => c.id == midTapId);
  final hasNearMidCheckpoint = v.checkpoints.any(
    (c) => c.atProgress != null && (c.atProgress! - 0.5).abs() < 0.1,
  );
  final needsMidTap = trust.requireExtraCheckpoints &&
      !hasMidId &&
      !hasNearMidCheckpoint;

  const midTapCheckpoint = SessionCheckpoint(
    id: midTapId,
    type: CheckpointType.tap,
    atProgress: 0.5,
    prompt: 'Нажми, чтобы подтвердить присутствие',
  );

  final newCheckpoints = [
    if (needsForceCamera) forceCameraCheckpoint,
    ...v.checkpoints,
    if (needsMidTap) midTapCheckpoint,
  ];

  return switch (v) {
    PassiveVerification p => p.copyWith(
        maxBgExits: maxExitsForLevel < p.maxBackgroundExits
            ? maxExitsForLevel
            : null,
        checkpoints: newCheckpoints,
      ),
    CameraVerification c => c.copyWith(
        checkpoints: newCheckpoints,
      ),
    InteractionVerification i => i.copyWith(
        checkpoints: newCheckpoints,
      ),
    HybridVerification h => h.copyWith(
        maxBgExits: maxExitsForLevel < h.maxBackgroundExits
            ? maxExitsForLevel
            : null,
        checkpoints: newCheckpoints,
      ),
  };
}
