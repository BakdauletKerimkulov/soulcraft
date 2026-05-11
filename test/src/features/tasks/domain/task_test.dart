import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/domain/task.dart';

void main() {
  group('VerificationLevel', () {
    test('basic has relaxed limits', () {
      expect(VerificationLevel.basic.maxBgSeconds, 15);
      expect(VerificationLevel.basic.maxBgExits, 3);
    });

    test('enhanced has moderate limits', () {
      expect(VerificationLevel.enhanced.maxBgSeconds, 10);
      expect(VerificationLevel.enhanced.maxBgExits, 2);
    });

    test('strict has tight limits', () {
      expect(VerificationLevel.strict.maxBgSeconds, 5);
      expect(VerificationLevel.strict.maxBgExits, 1);
    });
  });

  group('Verification.durationSeconds', () {
    test('passive returns duration', () {
      const v = Verification.passive(
        level: VerificationLevel.basic,
        duration: 600,
      );
      expect(v.durationSeconds, 600);
    });

    test('camera returns holdDuration', () {
      const v = Verification.camera(
        level: VerificationLevel.basic,
        holdDuration: 30,
      );
      expect(v.durationSeconds, 30);
    });

    test('interaction returns timerDuration (nullable)', () {
      const withTimer = Verification.interaction(
        level: VerificationLevel.basic,
        timerDuration: 300,
      );
      expect(withTimer.durationSeconds, 300);

      const noTimer = Verification.interaction(
        level: VerificationLevel.basic,
      );
      expect(noTimer.durationSeconds, isNull);
    });

    test('hybrid returns duration', () {
      const v = Verification.hybrid(
        level: VerificationLevel.basic,
        duration: 1800,
      );
      expect(v.durationSeconds, 1800);
    });
  });

  group('Verification.maxBackgroundExits', () {
    test('passive: uses custom value if set', () {
      const v = Verification.passive(
        level: VerificationLevel.basic,
        duration: 600,
        maxBgExits: 5,
      );
      expect(v.maxBackgroundExits, 5);
    });

    test('passive: falls back to level default', () {
      const v = Verification.passive(
        level: VerificationLevel.enhanced,
        duration: 600,
      );
      expect(v.maxBackgroundExits, 2);
    });

    test('camera: always uses level default', () {
      const v = Verification.camera(
        level: VerificationLevel.strict,
        holdDuration: 10,
      );
      expect(v.maxBackgroundExits, 1);
    });

    test('interaction: always uses level default', () {
      const v = Verification.interaction(
        level: VerificationLevel.basic,
      );
      expect(v.maxBackgroundExits, 3);
    });

    test('hybrid: uses custom value if set', () {
      const v = Verification.hybrid(
        level: VerificationLevel.basic,
        duration: 1800,
        maxBgExits: 1,
      );
      expect(v.maxBackgroundExits, 1);
    });
  });

  group('Verification.maxBackgroundSeconds', () {
    test('passive: uses custom value if set', () {
      const v = Verification.passive(
        level: VerificationLevel.basic,
        duration: 600,
        maxBgSeconds: 30,
      );
      expect(v.maxBackgroundSeconds, 30);
    });

    test('passive: falls back to level default', () {
      const v = Verification.passive(
        level: VerificationLevel.strict,
        duration: 600,
      );
      expect(v.maxBackgroundSeconds, 5);
    });

    test('hybrid: uses custom value if set', () {
      const v = Verification.hybrid(
        level: VerificationLevel.basic,
        duration: 1800,
        maxBgSeconds: 20,
      );
      expect(v.maxBackgroundSeconds, 20);
    });
  });

  group('Verification JSON round-trip', () {
    test('passive serializes/deserializes', () {
      const v = Verification.passive(
        level: VerificationLevel.enhanced,
        duration: 600,
        hasAudio: true,
      );
      final json = v.toJson();
      final parsed = Verification.fromJson(json);
      expect(parsed, isA<PassiveVerification>());
      expect(parsed.durationSeconds, 600);
      expect((parsed as PassiveVerification).hasAudio, true);
    });

    test('camera serializes/deserializes', () {
      const v = Verification.camera(
        level: VerificationLevel.strict,
        holdDuration: 10,
        maxRetries: 5,
      );
      final json = v.toJson();
      final parsed = Verification.fromJson(json);
      expect(parsed, isA<CameraVerification>());
      expect((parsed as CameraVerification).maxRetries, 5);
    });

    test('interaction serializes/deserializes', () {
      const v = Verification.interaction(
        level: VerificationLevel.basic,
        requiresMedia: true,
      );
      final json = v.toJson();
      final parsed = Verification.fromJson(json);
      expect(parsed, isA<InteractionVerification>());
      expect((parsed as InteractionVerification).requiresMedia, true);
    });

    test('hybrid serializes/deserializes', () {
      const v = Verification.hybrid(
        level: VerificationLevel.strict,
        duration: 1800,
        includesCamera: true,
      );
      final json = v.toJson();
      final parsed = Verification.fromJson(json);
      expect(parsed, isA<HybridVerification>());
      expect((parsed as HybridVerification).includesCamera, true);
    });
  });
}
