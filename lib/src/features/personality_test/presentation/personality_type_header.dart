import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../common_widgets/character_avatar.dart';
import '../domain/bigfive.dart';

class PersonalityTypeHeader extends StatelessWidget {
  final String code;
  final String fullCode;
  final String nameRu;
  final String groupRu;
  final String group;

  const PersonalityTypeHeader({
    super.key,
    required this.code,
    required this.fullCode,
    required this.nameRu,
    required this.groupRu,
    required this.group,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          CharacterAvatar(
            personalityCode: code,
            size: 160,
          ),
          gapH12,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.p14, vertical: Sizes.p6),
            decoration: BoxDecoration(
              color: Color(groupColors[group] ?? 0xFFA855F7).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              groupRu.toUpperCase(),
              style: TextStyle(
                color: Color(groupColors[group] ?? 0xFFA855F7),
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            fullCode,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
            ),
          ),
          Text(
            nameRu,
            style: const TextStyle(
              color: AppColors.purple200,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
