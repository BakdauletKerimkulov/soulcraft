import 'package:flutter/material.dart';

import '../../../../common_widgets/stat_card.dart';
import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';

class HomeStatsRow extends StatelessWidget {
  const HomeStatsRow({super.key, required this.coins});

  final int coins;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.local_fire_department,
            iconColor: AppColors.orange400,
            value: '0',
            label: 'Day Streak'.hardcoded,
          ),
        ),
        gapW12,
        Expanded(
          child: StatCard(
            icon: Icons.monetization_on,
            iconColor: AppColors.yellow400,
            value: '$coins',
            label: 'Coins'.hardcoded,
          ),
        ),
      ],
    );
  }
}
