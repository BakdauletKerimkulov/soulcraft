import 'package:flutter_test/flutter_test.dart';
import 'package:soulcraft/src/features/personality_test/domain/scoring.dart';

void main() {
  group('calculateResult', () {
    test('returns "high" when average > 3.5', () {
      expect(calculateResult(18, 5), 'high'); // avg 3.6
    });

    test('returns "low" when average < 2.5', () {
      expect(calculateResult(12, 5), 'low'); // avg 2.4
    });

    test('returns "neutral" when average between 2.5 and 3.5', () {
      expect(calculateResult(15, 5), 'neutral'); // avg 3.0
    });

    test('returns "neutral" when count is 0', () {
      expect(calculateResult(0, 0), 'neutral');
    });

    test('boundary: avg exactly 3.5 is neutral', () {
      expect(calculateResult(7, 2), 'neutral'); // avg 3.5
    });

    test('boundary: avg exactly 2.5 is neutral', () {
      expect(calculateResult(5, 2), 'neutral'); // avg 2.5
    });
  });

  group('BFAnswer', () {
    test('toJson produces correct map', () {
      const answer = BFAnswer(domain: 'E', facet: 3, score: 4);
      expect(answer.toJson(), {'domain': 'E', 'facet': 3, 'score': 4});
    });

    test('fromJson parses correctly', () {
      final answer = BFAnswer.fromJson({
        'domain': 'N',
        'facet': 1,
        'score': 5,
      });
      expect(answer.domain, 'N');
      expect(answer.facet, 1);
      expect(answer.score, 5);
    });

    test('facet can be null', () {
      const answer = BFAnswer(domain: 'O', score: 3);
      expect(answer.facet, isNull);
      expect(answer.toJson()['facet'], isNull);
    });
  });

  group('BFFacetResult', () {
    test('toJson/fromJson round-trip', () {
      const result = BFFacetResult(score: 12, count: 4, result: 'neutral');
      final json = result.toJson();
      final parsed = BFFacetResult.fromJson(json);
      expect(parsed.score, 12);
      expect(parsed.count, 4);
      expect(parsed.result, 'neutral');
    });
  });

  group('BFDomainResult', () {
    test('toJson/fromJson round-trip', () {
      const result = BFDomainResult(
        score: 30,
        count: 10,
        result: 'neutral',
        facets: {
          1: BFFacetResult(score: 8, count: 2, result: 'high'),
          2: BFFacetResult(score: 4, count: 2, result: 'low'),
        },
      );
      final json = result.toJson();
      final parsed = BFDomainResult.fromJson(json);
      expect(parsed.score, 30);
      expect(parsed.count, 10);
      expect(parsed.result, 'neutral');
      expect(parsed.facets.length, 2);
      expect(parsed.facets[1]!.result, 'high');
      expect(parsed.facets[2]!.result, 'low');
    });
  });

  group('processAnswers', () {
    test('groups answers by domain and computes results', () {
      final answers = [
        const BFAnswer(domain: 'E', facet: 1, score: 5),
        const BFAnswer(domain: 'E', facet: 1, score: 4),
        const BFAnswer(domain: 'E', facet: 2, score: 4),
        const BFAnswer(domain: 'N', facet: 1, score: 1),
        const BFAnswer(domain: 'N', facet: 1, score: 2),
      ];

      final results = processAnswers(answers);

      expect(results.containsKey('E'), true);
      expect(results.containsKey('N'), true);

      // E: total score=13, count=3, avg=4.33 => high
      expect(results['E']!.score, 13);
      expect(results['E']!.count, 3);
      expect(results['E']!.result, 'high');

      // E facet 1: score=9, count=2
      expect(results['E']!.facets[1]!.score, 9);
      expect(results['E']!.facets[1]!.count, 2);

      // E facet 2: score=4, count=1
      expect(results['E']!.facets[2]!.score, 4);
      expect(results['E']!.facets[2]!.count, 1);

      // N: total score=3, count=2, avg=1.5 => low
      expect(results['N']!.score, 3);
      expect(results['N']!.count, 2);
      expect(results['N']!.result, 'low');
    });

    test('handles empty answers list', () {
      final results = processAnswers([]);
      expect(results, isEmpty);
    });

    test('handles answers without facet', () {
      final answers = [
        const BFAnswer(domain: 'O', score: 4),
        const BFAnswer(domain: 'O', score: 5),
      ];

      final results = processAnswers(answers);
      expect(results['O']!.score, 9);
      expect(results['O']!.count, 2);
      expect(results['O']!.facets, isEmpty);
    });
  });

  group('resultsToJson / resultsFromJson', () {
    test('round-trip preserves data', () {
      final original = processAnswers([
        const BFAnswer(domain: 'E', facet: 1, score: 5),
        const BFAnswer(domain: 'E', facet: 2, score: 3),
        const BFAnswer(domain: 'N', facet: 1, score: 2),
      ]);

      final json = resultsToJson(original);
      final restored = resultsFromJson(json);

      expect(restored['E']!.score, original['E']!.score);
      expect(restored['E']!.count, original['E']!.count);
      expect(restored['E']!.result, original['E']!.result);
      expect(restored['N']!.score, original['N']!.score);
    });
  });
}
