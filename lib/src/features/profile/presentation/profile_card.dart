import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../common_widgets/character_avatar.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../localization/string_hardcoded.dart';

class ProfileCard extends StatelessWidget {
  final String personalityCode;
  final String gender;
  final String skinTone;
  final String name;
  final String heroTitle;
  final String memberSince;
  final bool isPremium;
  final VoidCallback onPremiumTap;

  const ProfileCard({
    super.key,
    required this.personalityCode,
    required this.gender,
    required this.skinTone,
    required this.name,
    required this.heroTitle,
    required this.memberSince,
    required this.isPremium,
    required this.onPremiumTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 28,
      child: Column(
        children: [
          Row(
            children: [
              CharacterAvatar(
                personalityCode: personalityCode,
                gender: gender,
                skinTone: skinTone,
                size: 80,
              ),
              gapW12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(name,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold)),
                        ),
                        if (isPremium)
                          const Icon(Icons.workspace_premium,
                              color: AppColors.amber400),
                      ],
                    ),
                    Text(heroTitle,
                        style: const TextStyle(
                            color: AppColors.purple300, fontSize: 13)),
                    Text('С нами с $memberSince'.hardcoded,
                        style: const TextStyle(
                            color: AppColors.purple400, fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (!isPremium)
            GradientButton(
              onPressed: onPremiumTap,
              colors: const [Color(0xFFD97706), Color(0xFFEA580C)],
              padding: const EdgeInsets.symmetric(vertical: Sizes.p14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.workspace_premium, color: Colors.white),
                  gapW8,
                  Text('Получить Premium'.hardcoded),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
