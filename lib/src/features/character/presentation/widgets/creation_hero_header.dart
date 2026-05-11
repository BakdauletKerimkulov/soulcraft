import 'package:flutter/material.dart';

import '../../../../common_widgets/character_avatar.dart';
import '../../../../common_widgets/pill.dart';
import '../../../../constants/app_sizes.dart';
import '../../../../constants/app_theme.dart';
import '../../../../localization/string_hardcoded.dart';
import '../../domain/gender.dart';
import '../../domain/hero_type.dart';
import '../../domain/skin_tone.dart';

class CreationHeroHeader extends StatelessWidget {
  const CreationHeroHeader({
    super.key,
    required this.hero,
    required this.personalityCode,
    required this.gender,
    required this.skinTone,
  });

  final HeroType hero;
  final String personalityCode;
  final Gender gender;
  final SkinTone skinTone;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Pill(
            bg: AppColors.primary.withValues(alpha: 0.2),
            border: AppColors.purple400.withValues(alpha: 0.3),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.auto_awesome,
                  size: 18,
                  color: AppColors.purple300,
                ),
                const SizedBox(width: 6),
                Text(
                  'Ваш тип героя'.hardcoded,
                  style: const TextStyle(color: AppColors.purple200),
                ),
              ],
            ),
          ),
        ),
        gapH12,
        CharacterAvatar(
          personalityCode: personalityCode,
          gender: gender.name,
          skinTone: skinTone.name,
          size: 140,
        ),
        gapH12,
        Text(
          hero.title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        gapH4,
        Text(
          hero.description,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.purple200, fontSize: 14),
        ),
      ],
    );
  }
}
