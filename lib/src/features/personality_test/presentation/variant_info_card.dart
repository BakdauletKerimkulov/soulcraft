import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../common_widgets/glass_card.dart';

class VariantInfoCard extends StatelessWidget {
  final String variant;

  const VariantInfoCard({super.key, required this.variant});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      gradient: variant == 'T'
          ? [const Color(0x44F25E62), const Color(0x44E74C3C)]
          : [const Color(0x4433A474), const Color(0x4427AE60)],
      borderColor: variant == 'T'
          ? const Color(0xFFF25E62).withValues(alpha: 0.4)
          : const Color(0xFF33A474).withValues(alpha: 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            variant == 'T' ? 'Турбулентный (-T)'.hardcoded : 'Уверенный (-A)'.hardcoded,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          gapH8,
          Text(
            variant == 'T'
                ? 'Вы склонны к переживаниям и стремитесь к совершенству. '
                    'Это даёт мотивацию, но может вызывать стресс.'.hardcoded
                : 'Вы уверены в себе и устойчивы к стрессу. '
                    'Вы спокойно справляетесь с трудностями.'.hardcoded,
            style: const TextStyle(color: AppColors.purple100, height: 1.5),
          ),
        ],
      ),
    );
  }
}
