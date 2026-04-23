import 'package:flutter/material.dart';

import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';

/// Weekly rank placeholder — currently shows a static "top 28%" message.
/// Will be data-driven once leaderboard is implemented.
class HomeRankingCard extends StatelessWidget {
  const HomeRankingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Sizes.p16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.blue500.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.emoji_events,
              color: AppColors.blue500,
              size: 24,
            ),
          ),
          gapW12,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Top 28% of players'.hardcoded,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Ahead of 72% this week.'.hardcoded,
                style: const TextStyle(color: AppColors.slate400, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
