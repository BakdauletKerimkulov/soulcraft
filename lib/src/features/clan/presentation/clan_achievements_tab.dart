import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';

class ClanAchievementsTab extends StatelessWidget {
  const ClanAchievementsTab({super.key});

  static const _achievements = [
    ('🏆', 'Первая победа', true),
    ('👥', '10 членов', true),
    ('🗺️', '5 территорий', false),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 100),
      children: [
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: _achievements.map((a) {
            return Container(
              decoration: BoxDecoration(
                gradient: a.$3
                    ? const LinearGradient(colors: [
                        Color(0x33FBBF24),
                        Color(0x33FB923C),
                      ])
                    : null,
                color: a.$3 ? null : AppColors.slate900.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: a.$3
                      ? AppColors.amber400.withValues(alpha: 0.5)
                      : Colors.white12,
                  width: 2,
                ),
              ),
              child: Opacity(
                opacity: a.$3 ? 1 : 0.5,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(a.$1, style: const TextStyle(fontSize: 28)),
                    gapH4,
                    Text(a.$2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 11)),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
