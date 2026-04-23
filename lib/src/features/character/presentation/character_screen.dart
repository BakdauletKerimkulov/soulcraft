import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../user/application/user_doc_sync_service.dart';
import '../../user/application/character_profile_controller.dart';
import '../../../common_widgets/gradient_background.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import 'character_hero_card.dart';
import 'stats_section.dart';
import 'achievements_section.dart';
import 'appearance_dialog.dart';
import '../domain/character_model.dart';

class CharacterScreen extends ConsumerWidget {
  const CharacterScreen({super.key});

  List<AchievementItem> _achievements(Character c) {
    final maxStat = [
      c.stats.focus,
      c.stats.communication,
      c.stats.creativity,
      c.stats.physical,
      c.stats.family,
    ].reduce((a, b) => a > b ? a : b);
    return [
      AchievementItem(
        emoji: '🎯',
        title: 'Первый шаг'.hardcoded,
        unlocked: c.level >= 1,
      ),
      AchievementItem(
        emoji: '⚔️',
        title: 'Воин духа'.hardcoded,
        unlocked: c.level >= 3,
      ),
      AchievementItem(
        emoji: '🦋',
        title: 'Социальная бабочка'.hardcoded,
        unlocked: c.stats.communication >= 25,
      ),
      AchievementItem(
        emoji: '🔥',
        title: 'Мастер привычек'.hardcoded,
        unlocked: false,
      ),
      AchievementItem(
        emoji: '👑',
        title: 'Легенда клана'.hardcoded,
        unlocked: c.level >= 10,
      ),
      AchievementItem(
        emoji: '📚',
        title: 'Книжный червь'.hardcoded,
        unlocked: maxStat >= 50,
      ),
    ];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(userDocProvider).valueOrNull?.character;
    if (c == null) return const SizedBox.shrink();

    final profileCtrl =
        ref.read(characterProfileControllerProvider.notifier);

    return GradientBackground(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Мой герой'.hardcoded,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Развивай характеристики'.hardcoded,
                    style: const TextStyle(color: AppColors.purple300),
                  ),
                ],
              ),
              IconButton(
                onPressed: () => context.go('/character/profile'),
                icon: const Icon(Icons.settings, color: Colors.white),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.1),
                  shape: const CircleBorder(),
                ),
              ),
            ],
          ),
          gapH16,
          CharacterHeroCard(
            personalityCode:
                c.personalityCode?.replaceAll(RegExp(r'-[AT]$'), '') ?? 'INTJ',
            gender: c.gender.name,
            skinTone: c.skinTone,
            name: c.name,
            heroTitle: c.heroTitle,
            level: c.level,
            isPremium: c.isPremium,
            onAppearanceTap: () =>
                handleAppearanceTap(context, c, profileCtrl),
          ),
          gapH16,
          StatsSection(stats: c.stats),
          gapH16,
          AchievementsSection(achievements: _achievements(c)),
        ],
      ),
    );
  }
}
