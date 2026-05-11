import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';
import 'home_quick_action_card.dart';

class HomeQuickActionsSection extends StatelessWidget {
  const HomeQuickActionsSection({super.key});

  static const _h = EdgeInsets.symmetric(horizontal: Sizes.p16);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: _h,
          child: Text(
            'Quick Actions'.hardcoded,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        gapH12,
        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: _h,
            children: [
              HomeQuickActionCard(
                icon: Icons.self_improvement,
                iconColor: AppColors.yellow400,
                title: 'Медитация'.hardcoded,
                subtitle: '10 мин'.hardcoded,
                onTap: () => context.go('/tasks'),
              ),
              gapW12,
              HomeQuickActionCard(
                icon: Icons.monitor_heart,
                iconColor: AppColors.green500,
                title: 'Осанка'.hardcoded,
                subtitle: '2 мин'.hardcoded,
                onTap: () => context.go('/tasks'),
              ),
              gapW12,
              HomeQuickActionCard(
                icon: Icons.fitness_center,
                iconColor: AppColors.purple400,
                title: 'Тренировка'.hardcoded,
                subtitle: '15 мин'.hardcoded,
                onTap: () => context.go('/tasks'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
