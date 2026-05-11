import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/tasks/domain/task.dart';
import 'package:soulcraft/src/features/tasks/features/trust/domain/trust_score.dart';

void main() {
  group('TrustScore.level', () {
    test('score >= 0.8 → high', () {
      const ts = TrustScore(score: 0.9);
      expect(ts.level, TrustLevel.high);
    });

    test('score == 0.8 → high', () {
      const ts = TrustScore(score: 0.8);
      expect(ts.level, TrustLevel.high);
    });

    test('score 0.5..0.79 → medium', () {
      const ts = TrustScore(score: 0.6);
      expect(ts.level, TrustLevel.medium);
    });

    test('score == 0.5 → medium', () {
      const ts = TrustScore(score: 0.5);
      expect(ts.level, TrustLevel.medium);
    });

    test('score 0.3..0.49 → low', () {
      const ts = TrustScore(score: 0.35);
      expect(ts.level, TrustLevel.low);
    });

    test('score < 0.3 → suspicious', () {
      const ts = TrustScore(score: 0.1);
      expect(ts.level, TrustLevel.suspicious);
    });
  });

  group('TrustScore.effectiveLevel', () {
    test('high trust + strict base → enhanced (relaxed)', () {
      const ts = TrustScore(score: 0.9);
      expect(
        ts.effectiveLevel(VerificationLevel.strict),
        VerificationLevel.enhanced,
      );
    });

    test('high trust + basic base → basic (no change)', () {
      const ts = TrustScore(score: 0.9);
      expect(
        ts.effectiveLevel(VerificationLevel.basic),
        VerificationLevel.basic,
      );
    });

    test('medium trust → returns base as-is', () {
      const ts = TrustScore(score: 0.6);
      expect(
        ts.effectiveLevel(VerificationLevel.basic),
        VerificationLevel.basic,
      );
      expect(
        ts.effectiveLevel(VerificationLevel.strict),
        VerificationLevel.strict,
      );
    });

    test('low trust + basic → enhanced (tightened)', () {
      const ts = TrustScore(score: 0.35);
      expect(
        ts.effectiveLevel(VerificationLevel.basic),
        VerificationLevel.enhanced,
      );
    });

    test('low trust + strict → strict (no change)', () {
      const ts = TrustScore(score: 0.35);
      expect(
        ts.effectiveLevel(VerificationLevel.strict),
        VerificationLevel.strict,
      );
    });

    test('suspicious → always strict', () {
      const ts = TrustScore(score: 0.1);
      expect(
        ts.effectiveLevel(VerificationLevel.basic),
        VerificationLevel.strict,
      );
      expect(
        ts.effectiveLevel(VerificationLevel.enhanced),
        VerificationLevel.strict,
      );
    });
  });

  group('TrustScore boolean flags', () {
    test('requireExtraCheckpoints: score < 0.4', () {
      expect(const TrustScore(score: 0.3).requireExtraCheckpoints, true);
      expect(const TrustScore(score: 0.4).requireExtraCheckpoints, false);
      expect(const TrustScore(score: 0.5).requireExtraCheckpoints, false);
    });

    test('forceCamera: score < 0.2', () {
      expect(const TrustScore(score: 0.1).forceCamera, true);
      expect(const TrustScore(score: 0.2).forceCamera, false);
      expect(const TrustScore(score: 0.5).forceCamera, false);
    });
  });

  group('TrustScore.rewardMultiplier', () {
    test('high trust → 1.2x', () {
      expect(const TrustScore(score: 0.9).rewardMultiplier, 1.2);
    });

    test('medium trust → 1.0x', () {
      expect(const TrustScore(score: 0.6).rewardMultiplier, 1.0);
    });

    test('low trust → 0.8x', () {
      expect(const TrustScore(score: 0.35).rewardMultiplier, 0.8);
    });

    test('suspicious → 0.5x', () {
      expect(const TrustScore(score: 0.1).rewardMultiplier, 0.5);
    });
  });

  group('TrustScore defaults', () {
    test('default score is 0.5', () {
      const ts = TrustScore();
      expect(ts.score, 0.5);
      expect(ts.totalCompleted, 0);
      expect(ts.flagCount, 0);
      expect(ts.lastUpdated, isNull);
      expect(ts.recentSignals, isEmpty);
    });
  });
}
