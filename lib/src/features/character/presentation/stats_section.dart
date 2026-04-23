import 'package:flutter/material.dart';

import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/progress_bar.dart';
import '../../../common_widgets/section_header.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../domain/character_model.dart';
import '../domain/stat_type.dart';

class StatsSection extends StatelessWidget {
  final Stats stats;

  const StatsSection({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            icon: Icons.trending_up,
            title: 'Характеристики'.hardcoded,
          ),
          const SizedBox(height: 14),
          ...StatType.values.map(
            (type) => _StatRow(type: type, value: type.valueOf(stats)),
          ),
          const _HintBox(),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.type, required this.value});

  final StatType type;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(type.emoji, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 6),
                  Text(
                    type.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Text(
                '$value / 100',
                style: const TextStyle(
                  color: AppColors.purple300,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ProgressBar(value: value / 100, colors: [type.color, type.color]),
        ],
      ),
    );
  }
}

class _HintBox extends StatelessWidget {
  const _HintBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: Sizes.p8),
      padding: const EdgeInsets.all(Sizes.p12),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Text(
        '💡 Выполняй задания, чтобы прокачивать характеристики'.hardcoded,
        style: const TextStyle(color: AppColors.purple200, fontSize: 12),
      ),
    );
  }
}
