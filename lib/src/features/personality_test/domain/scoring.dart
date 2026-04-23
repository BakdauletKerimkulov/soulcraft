class BFAnswer {
  final String domain;
  final int? facet;
  final int score;

  const BFAnswer({
    required this.domain,
    this.facet,
    required this.score,
  });

  Map<String, dynamic> toJson() => {
        'domain': domain,
        'facet': facet,
        'score': score,
      };

  factory BFAnswer.fromJson(Map<String, dynamic> json) => BFAnswer(
        domain: json['domain'] as String,
        facet: json['facet'] as int?,
        score: json['score'] as int,
      );
}

class BFFacetResult {
  final int score;
  final int count;
  final String result;

  const BFFacetResult({
    required this.score,
    required this.count,
    required this.result,
  });

  Map<String, dynamic> toJson() => {
        'score': score,
        'count': count,
        'result': result,
      };

  factory BFFacetResult.fromJson(Map<String, dynamic> json) => BFFacetResult(
        score: json['score'] as int,
        count: json['count'] as int,
        result: json['result'] as String,
      );
}

class BFDomainResult {
  final int score;
  final int count;
  final String result;
  final Map<int, BFFacetResult> facets;

  const BFDomainResult({
    required this.score,
    required this.count,
    required this.result,
    required this.facets,
  });

  Map<String, dynamic> toJson() => {
        'score': score,
        'count': count,
        'result': result,
        'facets': facets.map(
          (key, value) => MapEntry(key.toString(), value.toJson()),
        ),
      };

  factory BFDomainResult.fromJson(Map<String, dynamic> json) {
    final facetsJson = json['facets'] as Map<String, dynamic>;
    final facets = facetsJson.map(
      (key, value) => MapEntry(
        int.parse(key),
        BFFacetResult.fromJson(value as Map<String, dynamic>),
      ),
    );
    return BFDomainResult(
      score: json['score'] as int,
      count: json['count'] as int,
      result: json['result'] as String,
      facets: facets,
    );
  }
}

String calculateResult(int score, int count) {
  if (count == 0) return 'neutral';
  final avg = score / count;
  if (avg > 3.5) return 'high';
  if (avg < 2.5) return 'low';
  return 'neutral';
}

Map<String, BFDomainResult> processAnswers(List<BFAnswer> answers) {
  // Group answers by domain
  final Map<String, List<BFAnswer>> domainGroups = {};
  for (final answer in answers) {
    domainGroups.putIfAbsent(answer.domain, () => []).add(answer);
  }

  final Map<String, BFDomainResult> results = {};

  for (final entry in domainGroups.entries) {
    final domain = entry.key;
    final domainAnswers = entry.value;

    // Calculate domain totals
    int domainScore = 0;
    int domainCount = 0;

    // Group by facet
    final Map<int, List<BFAnswer>> facetGroups = {};
    for (final answer in domainAnswers) {
      domainScore += answer.score;
      domainCount++;
      if (answer.facet != null) {
        facetGroups.putIfAbsent(answer.facet!, () => []).add(answer);
      }
    }

    // Calculate facet results
    final Map<int, BFFacetResult> facetResults = {};
    for (final facetEntry in facetGroups.entries) {
      final facetNum = facetEntry.key;
      final facetAnswers = facetEntry.value;

      int facetScore = 0;
      int facetCount = 0;
      for (final a in facetAnswers) {
        facetScore += a.score;
        facetCount++;
      }

      facetResults[facetNum] = BFFacetResult(
        score: facetScore,
        count: facetCount,
        result: calculateResult(facetScore, facetCount),
      );
    }

    results[domain] = BFDomainResult(
      score: domainScore,
      count: domainCount,
      result: calculateResult(domainScore, domainCount),
      facets: facetResults,
    );
  }

  return results;
}

/// Serialize full results map to JSON
Map<String, dynamic> resultsToJson(Map<String, BFDomainResult> results) {
  return results.map((key, value) => MapEntry(key, value.toJson()));
}

/// Deserialize full results map from JSON
Map<String, BFDomainResult> resultsFromJson(Map<String, dynamic> json) {
  return json.map(
    (key, value) => MapEntry(
      key,
      BFDomainResult.fromJson(value as Map<String, dynamic>),
    ),
  );
}
