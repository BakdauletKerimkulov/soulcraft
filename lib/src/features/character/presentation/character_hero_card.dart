import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../common_widgets/character_avatar.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../localization/string_hardcoded.dart';

class CharacterHeroCard extends StatelessWidget {
  final String personalityCode;
  final String gender;
  final String skinTone;
  final String name;
  final String heroTitle;
  final int level;
  final bool isPremium;
  final VoidCallback onAppearanceTap;

  const CharacterHeroCard({
    super.key,
    required this.personalityCode,
    required this.gender,
    required this.skinTone,
    required this.name,
    required this.heroTitle,
    required this.level,
    required this.isPremium,
    required this.onAppearanceTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 28,
      child: Column(
        children: [
          Row(
            children: [
              Hero(
                tag: 'character-avatar',
                child: CharacterAvatar(
                  personalityCode: personalityCode,
                  gender: gender,
                  skinTone: skinTone,
                  size: 80,
                ),
              ),
              const SizedBox(width: Sizes.p14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold)),
                    gapH4,
                    Text('$heroTitle • Уровень $level'.hardcoded,
                        style: const TextStyle(color: AppColors.amber400)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Sizes.p14),
          _appearanceButton(),
        ],
      ),
    );
  }

  Widget _appearanceButton() {
    return GradientButton(
      onPressed: onAppearanceTap,
      padding: const EdgeInsets.symmetric(vertical: Sizes.p12),
      colors: isPremium ? null : [Colors.grey.shade700, Colors.grey.shade800],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(isPremium ? Icons.auto_awesome : Icons.lock,
              color: Colors.white, size: 18),
          gapW8,
          Text('Изменить внешность'.hardcoded),
          if (!isPremium) ...[
            const SizedBox(width: Sizes.p6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: Sizes.p6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.amber400,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('PRO',
                  style: TextStyle(
                      color: Color(0xFF78350F),
                      fontSize: 9,
                      fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }
}
