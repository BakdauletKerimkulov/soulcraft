import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/personality_test/domain/personality_type.dart';
import 'package:soulcraft/src/features/personality_test/domain/scoring.dart';

void main() {
  group('derivePersonalityType', () {
    /// Helper: build BFDomainResult scores from percentage values.
    /// Percentage p corresponds to score = p/100 * count * 5.
    Map<String, BFDomainResult> makeScores({
      required double e,
      required double o,
      required double a,
      required double c,
      required double n,
    }) {
      BFDomainResult domain(double pct) {
        // count=10, maxScore=50. score = pct/100 * 50
        final score = (pct / 100 * 50).round();
        return BFDomainResult(
          score: score,
          count: 10,
          result: calculateResult(score, 10),
          facets: {},
        );
      }

      return {
        'E': domain(e),
        'O': domain(o),
        'A': domain(a),
        'C': domain(c),
        'N': domain(n),
      };
    }

    test('high E, high O, low A, high C, high N → ENTJ-T', () {
      final scores = makeScores(e: 80, o: 70, a: 30, c: 70, n: 60);
      final result = derivePersonalityType(scores);
      expect(result.code, 'ENTJ');
      expect(result.variant, 'T');
      expect(result.fullCode, 'ENTJ-T');
      expect(result.group, 'Analysts');
    });

    test('low E, high O, high A, low C, low N → INFP-A', () {
      final scores = makeScores(e: 30, o: 70, a: 70, c: 30, n: 30);
      final result = derivePersonalityType(scores);
      expect(result.code, 'INFP');
      expect(result.variant, 'A');
      expect(result.fullCode, 'INFP-A');
      expect(result.group, 'Diplomats');
    });

    test('high E, low O, high A, high C, low N → ESFJ-A', () {
      final scores = makeScores(e: 80, o: 30, a: 70, c: 70, n: 30);
      final result = derivePersonalityType(scores);
      expect(result.code, 'ESFJ');
      expect(result.variant, 'A');
      expect(result.group, 'Sentinels');
    });

    test('low E, low O, low A, low C, high N → ISTP-T', () {
      final scores = makeScores(e: 30, o: 30, a: 30, c: 30, n: 70);
      final result = derivePersonalityType(scores);
      expect(result.code, 'ISTP');
      expect(result.variant, 'T');
      expect(result.group, 'Explorers');
    });

    test('all at 50% boundary → ENFJ-T', () {
      final scores = makeScores(e: 50, o: 50, a: 50, c: 50, n: 50);
      final result = derivePersonalityType(scores);
      // 50 >= 50 → E, N, F, J, T
      expect(result.code, 'ENFJ');
      expect(result.variant, 'T');
    });

    test('percentages map is populated', () {
      final scores = makeScores(e: 60, o: 70, a: 40, c: 80, n: 20);
      final result = derivePersonalityType(scores);
      expect(result.percentages.keys, containsAll(['E', 'O', 'A', 'C', 'N']));
    });

    test('result contains Russian name', () {
      final scores = makeScores(e: 30, o: 70, a: 30, c: 70, n: 30);
      final result = derivePersonalityType(scores);
      // INTJ
      expect(result.code, 'INTJ');
      expect(result.nameRu, 'Архитектор');
      expect(result.nameEn, 'Architect');
    });

    test('handles missing domain with 50% default', () {
      final scores = <String, BFDomainResult>{
        'E': BFDomainResult(
          score: 40,
          count: 10,
          result: 'high',
          facets: {},
        ),
      };
      // Missing O, A, C, N → pct returns 50 for each
      final result = derivePersonalityType(scores);
      // E: 40/(10*5)*100 = 80% → E
      // O,A,C: 50% → N, F, J
      // N: 50% → T
      expect(result.code, 'ENFJ');
    });

    test('all 16 type codes are covered in typeInfo', () {
      for (final code in allTypeCodes) {
        expect(code.length, 4);
      }
      expect(allTypeCodes.length, 16);
    });
  });

  group('groupColors', () {
    test('contains all 4 groups', () {
      expect(groupColors.keys, containsAll([
        'Analysts',
        'Diplomats',
        'Sentinels',
        'Explorers',
      ]));
    });
  });
}
