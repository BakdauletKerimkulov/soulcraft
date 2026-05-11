import 'package:flutter/material.dart';

import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';

/// Home screen profile card — avatar with level badge, name, XP bar.
class HomeProfileCard extends StatelessWidget {
  const HomeProfileCard({
    super.key,
    required this.name,
    required this.level,
    required this.exp,
    required this.expToNext,
    required this.expProgress,
    required this.avatarEmoji,
    required this.onTap,
  });

  final String name;
  final int level;
  final int exp;
  final int expToNext;
  final double expProgress;
  final String avatarEmoji;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(Sizes.p16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: Row(
          children: [
            _Avatar(emoji: avatarEmoji, level: level),
            gapW16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '$exp / $expToNext XP',
                        style: const TextStyle(
                          color: AppColors.slate400,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  gapH8,
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: expProgress,
                      minHeight: 6,
                      backgroundColor: Colors.white.withValues(alpha: 0.1),
                      valueColor: const AlwaysStoppedAnimation(
                        AppColors.yellow400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.emoji, required this.level});
  final String emoji;
  final int level;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: Sizes.p56,
          height: Sizes.p56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.green500, width: 2.5),
            color: const Color(0xFF2A2A3E),
          ),
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 28)),
          ),
        ),
        Positioned(
          bottom: -4,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: Sizes.p8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.green500,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'LV.$level',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
