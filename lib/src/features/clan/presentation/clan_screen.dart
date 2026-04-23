import 'package:flutter/material.dart';

import '../../../common_widgets/gradient_background.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import 'clan_achievements_tab.dart';
import 'clan_info_card.dart';
import 'members_tab.dart';
import 'territories_tab.dart';

class ClanScreen extends StatefulWidget {
  const ClanScreen({super.key});
  @override
  State<ClanScreen> createState() => _ClanScreenState();
}

class _ClanScreenState extends State<ClanScreen> with TickerProviderStateMixin {
  late final TabController tabs = TabController(length: 3, vsync: this);

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Клан'.hardcoded,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Вместе к победе'.hardcoded,
            style: const TextStyle(color: AppColors.purple300),
          ),
          const SizedBox(height: 14),
          const ClanInfoCard(),
          gapH16,
          Container(
            decoration: BoxDecoration(
              color: AppColors.purple900.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
            ),
            child: TabBar(
              controller: tabs,
              indicator: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(10),
              ),
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.white,
              unselectedLabelColor: AppColors.purple300,
              tabs: [
                Tab(text: 'Участники'.hardcoded),
                Tab(text: 'Территории'.hardcoded),
                Tab(text: 'Награды'.hardcoded),
              ],
            ),
          ),
          gapH12,
          Expanded(
            child: TabBarView(
              controller: tabs,
              children: const [
                MembersTab(),
                TerritoriesTab(),
                ClanAchievementsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
