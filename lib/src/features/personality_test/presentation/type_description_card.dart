import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../common_widgets/glass_card.dart';
import '../domain/bigfive.dart';

class TypeDescriptionCard extends StatelessWidget {
  final String emoji;
  final String nameRu;
  final String code;
  final String descriptionRu;
  final Map<String, BFDomainResult> scores;
  final Map<String, double> pct;

  const TypeDescriptionCard({
    super.key,
    required this.emoji,
    required this.nameRu,
    required this.code,
    required this.descriptionRu,
    required this.scores,
    required this.pct,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '$nameRu ($code)',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            descriptionRu,
            style: const TextStyle(
              color: AppColors.purple100,
              fontSize: 15,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 14),
          ..._domainSummaries(),
        ],
      ),
    );
  }

  List<Widget> _domainSummaries() {
    final meta = [
      ('E', 'Экстраверсия'.hardcoded),
      ('O', 'Открытость'.hardcoded),
      ('A', 'Доброжелательность'.hardcoded),
      ('C', 'Добросовестность'.hardcoded),
      ('N', 'Нейротизм'.hardcoded),
    ];
    return meta.map((m) {
      final domain = scores[m.$1];
      if (domain == null) return const SizedBox.shrink();
      final template = domainTemplates.where((t) => t.domain == m.$1).firstOrNull;
      final resultText = template?.results
          .where((r) => r.score == domain.result)
          .firstOrNull
          ?.text;
      return Padding(
        padding: const EdgeInsets.only(bottom: Sizes.p12),
        child: Container(
          padding: const EdgeInsets.all(Sizes.p12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    m.$2,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  _levelBadge(domain.result),
                ],
              ),
              if (resultText != null) ...[
                const SizedBox(height: 6),
                Text(
                  resultText,
                  style: const TextStyle(color: AppColors.purple200, fontSize: 13, height: 1.4),
                ),
              ],
            ],
          ),
        ),
      );
    }).toList();
  }

  Widget _levelBadge(String result) {
    final (label, color) = switch (result) {
      'high' => ('Высокий'.hardcoded, AppColors.green500),
      'low' => ('Низкий'.hardcoded, AppColors.orange400),
      _ => ('Средний'.hardcoded, AppColors.blue300),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Sizes.p8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}
