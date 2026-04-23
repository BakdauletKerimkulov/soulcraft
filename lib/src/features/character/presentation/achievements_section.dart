import 'package:flutter/material.dart';

import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/section_header.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';

class AchievementItem {
  final String emoji;
  final String title;
  final bool unlocked;
  const AchievementItem({
    required this.emoji,
    required this.title,
    required this.unlocked,
  });
}

class AchievementsSection extends StatelessWidget {
  final List<AchievementItem> achievements;

  const AchievementsSection({super.key, required this.achievements});

  @override
  Widget build(BuildContext context) {
    final unlockedCount = achievements.where((a) => a.unlocked).length;
    return GlassCard(
      gradient: [const Color(0x66B45309), const Color(0x66C2410C)],
      borderColor: AppColors.amber400.withValues(alpha: 0.3),
      child: Column(
        children: [
          SectionHeader(
            icon: Icons.emoji_events,
            iconColor: AppColors.amber400,
            title: 'Достижения'.hardcoded,
          ),
          const SizedBox(height: 14),
          _AchievementsGrid(achievements: achievements),
          gapH12,
          Text(
            'Открыто: $unlockedCount / ${achievements.length}'.hardcoded,
            style: const TextStyle(color: AppColors.amber400, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _AchievementsGrid extends StatelessWidget {
  const _AchievementsGrid({required this.achievements});

  final List<AchievementItem> achievements;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: achievements.map((a) {
        return Container(
          decoration: BoxDecoration(
            gradient: a.unlocked
                ? const LinearGradient(
                    colors: [Color(0x33FBBF24), Color(0x33FB923C)],
                  )
                : null,
            color:
                a.unlocked ? null : AppColors.slate900.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: a.unlocked
                  ? AppColors.amber400.withValues(alpha: 0.5)
                  : Colors.white12,
              width: 2,
            ),
          ),
          child: Opacity(
            opacity: a.unlocked ? 1 : 0.5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(a.emoji, style: const TextStyle(fontSize: 28)),
                gapH4,
                Text(
                  a.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
