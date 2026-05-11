import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/domain/task.dart';
import 'package:soulcraft/src/features/tasks/features/checkpoint/domain/checkpoint_type.dart';
import 'package:soulcraft/src/features/tasks/features/trust/domain/trust_effects.dart';
import 'package:soulcraft/src/features/tasks/features/trust/domain/trust_score.dart';

void main() {
  group('applyTrustEffects', () {
    const highTrust = TrustScore(score: 0.9);
    const mediumTrust = TrustScore(score: 0.6);
    const lowTrust = TrustScore(score: 0.35);
    const suspiciousTrust = TrustScore(score: 0.1);

    const basePassive = Verification.passive(
      level: VerificationLevel.basic,
      duration: 600,
    );

    test('high trust does not add checkpoints', () {
      final result = applyTrustEffects(basePassive, highTrust);
      expect(result.checkpoints, isEmpty);
    });

    test('medium trust does not add checkpoints', () {
      final result = applyTrustEffects(basePassive, mediumTrust);
      expect(result.checkpoints, isEmpty);
    });

    test('low trust (requireExtraCheckpoints) adds mid-tap checkpoint', () {
      const lowExtraTrust = TrustScore(score: 0.35);
      final result = applyTrustEffects(basePassive, lowExtraTrust);
      final midTap = result.checkpoints.where((c) => c.id == 'trust_mid_tap');
      expect(midTap.length, 1);
      expect(midTap.first.type, CheckpointType.tap);
      expect(midTap.first.atProgress, 0.5);
    });

    test('suspicious trust adds force-camera checkpoint', () {
      final result = applyTrustEffects(basePassive, suspiciousTrust);
      final forceCamera = result.checkpoints
          .where((c) => c.id == 'trust_force_camera');
      expect(forceCamera.length, 1);
      expect(forceCamera.first.type, CheckpointType.photo);
      expect(forceCamera.first.atProgress, 0.0);
    });

    test('suspicious trust does NOT add force-camera to CameraVerification',
        () {
      const cameraVerification = Verification.camera(
        level: VerificationLevel.enhanced,
        holdDuration: 30,
      );
      final result = applyTrustEffects(cameraVerification, suspiciousTrust);
      final forceCamera = result.checkpoints
          .where((c) => c.id == 'trust_force_camera');
      expect(forceCamera, isEmpty);
    });

    test('idempotent: applying twice does not duplicate checkpoints', () {
      final first = applyTrustEffects(basePassive, suspiciousTrust);
      final second = applyTrustEffects(first, suspiciousTrust);

      final forceCameraCount =
          second.checkpoints.where((c) => c.id == 'trust_force_camera').length;
      final midTapCount =
          second.checkpoints.where((c) => c.id == 'trust_mid_tap').length;

      expect(forceCameraCount, 1);
      expect(midTapCount, 1);
    });

    test('tightens maxBgExits for passive verification', () {
      final result = applyTrustEffects(basePassive, suspiciousTrust);
      // suspicious → strict → maxExitsForLevel = 1
      // base basic → 3 exits. 1 < 3 → applied
      expect(result.maxBackgroundExits, 1);
    });

    test('does NOT loosen maxBgExits if base is already stricter', () {
      const strictPassive = Verification.passive(
        level: VerificationLevel.strict,
        duration: 600,
        maxBgExits: 1,
      );
      // high trust → effLevel enhanced → maxExitsForLevel = 2
      // but 2 > 1 (base), so null → falls back to original
      final result = applyTrustEffects(strictPassive, highTrust);
      expect(result.maxBackgroundExits, 1);
    });

    test('does not add mid-tap if existing checkpoint near 0.5', () {
      const withMidCheckpoint = Verification.passive(
        level: VerificationLevel.basic,
        duration: 600,
        checkpoints: [
          SessionCheckpoint(
            id: 'existing_mid',
            type: CheckpointType.question,
            atProgress: 0.48,
            prompt: 'Test',
          ),
        ],
      );
      final result = applyTrustEffects(withMidCheckpoint, lowTrust);
      final midTap = result.checkpoints.where((c) => c.id == 'trust_mid_tap');
      expect(midTap, isEmpty);
    });

    test('works with HybridVerification', () {
      const hybrid = Verification.hybrid(
        level: VerificationLevel.basic,
        duration: 1800,
      );
      final result = applyTrustEffects(hybrid, suspiciousTrust);
      expect(result.maxBackgroundExits, 1);
      expect(
        result.checkpoints.any((c) => c.id == 'trust_force_camera'),
        true,
      );
    });

    test('works with InteractionVerification', () {
      const interaction = Verification.interaction(
        level: VerificationLevel.basic,
      );
      final result = applyTrustEffects(interaction, suspiciousTrust);
      expect(
        result.checkpoints.any((c) => c.id == 'trust_force_camera'),
        true,
      );
    });
  });
}
