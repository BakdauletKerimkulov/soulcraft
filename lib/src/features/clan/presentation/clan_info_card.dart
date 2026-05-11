import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/buttons.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';

class ClanInfoCard extends StatelessWidget {
  const ClanInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      gradient: [const Color(0x661E3A8A), const Color(0x66312E81)],
      borderColor: AppColors.blue500.withValues(alpha: 0.3),
      radius: 28,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.blue600, AppColors.indigoDark],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text('🐉', style: TextStyle(fontSize: 32)),
                ),
              ),
              gapW12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Драконы Севера'.hardcoded,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Уровень 8 • Ранг #45'.hardcoded,
                      style: const TextStyle(color: AppColors.blue300),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _ClanStat(
                  icon: Icons.people,
                  label: 'Участники'.hardcoded,
                  value: '24/30',
                ),
              ),
              gapW8,
              Expanded(
                child: _ClanStat(
                  icon: Icons.location_on,
                  label: 'Территории'.hardcoded,
                  value: '12',
                ),
              ),
              gapW8,
              Expanded(
                child: _ClanStat(
                  icon: Icons.emoji_events,
                  label: 'Ранг'.hardcoded,
                  value: '#45',
                ),
              ),
            ],
          ),
          gapH12,
          PrimaryButton(
            onPressed: () => context.go('/clan/chat'),
            color: AppColors.blue600,
            child: Text('Клановый чат'.hardcoded),
          ),
        ],
      ),
    );
  }
}

class _ClanStat extends StatelessWidget {
  const _ClanStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Sizes.p10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.blue500.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.blue300, size: 14),
              gapW4,
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.blue300,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          gapH4,
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
