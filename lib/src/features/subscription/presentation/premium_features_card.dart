import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../common_widgets/glass_card.dart';

class PremiumFeaturesCard extends StatelessWidget {
  const PremiumFeaturesCard({super.key});

  static final _features = [
    'Все из бесплатной версии'.hardcoded,
    'Безлимитные задания'.hardcoded,
    'Эксклюзивные скины и предметы'.hardcoded,
    'Расширенная статистика'.hardcoded,
    'Приоритетная поддержка'.hardcoded,
    '+500 премиум валюты каждый месяц'.hardcoded,
    'Доступ к ранним обновлениям'.hardcoded,
    'Уникальная иконка Premium'.hardcoded,
  ];

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.purple400),
              const SizedBox(width: 6),
              Text('Все возможности Premium'.hardcoded,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          gapH12,
          ..._features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: Sizes.p8),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check,
                          size: 14, color: AppColors.purple300),
                    ),
                    gapW8,
                    Expanded(
                      child: Text(f,
                          style: const TextStyle(color: AppColors.purple100)),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
