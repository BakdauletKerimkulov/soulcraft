import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common_widgets/glass_card.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../tasks/features/trust/domain/trust_score.dart';
import '../../user/application/user_doc_sync_service.dart';

/// Profile card showing the user's trust level and score.
///
/// Trust score drives verification strictness — higher trust means softer
/// checks, lower trust triggers extra checkpoints.
class TrustIndicatorCard extends ConsumerWidget {
  const TrustIndicatorCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trust = ref.watch(userDocProvider).valueOrNull?.trustScore ?? const TrustScore();
    final meta = _TrustLevelMeta.forLevel(trust.level);
    final percent = (trust.score * 100).round();

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(meta.icon, color: meta.color, size: 22),
              gapW8,
              Text(
                'Уровень доверия'.hardcoded,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Text(
                '$percent%',
                style: TextStyle(
                  color: meta.color,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          gapH12,
          ClipRRect(
            borderRadius: BorderRadius.circular(Sizes.p4),
            child: LinearProgressIndicator(
              value: trust.score.clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation(meta.color),
            ),
          ),
          gapH12,
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Sizes.p12,
                  vertical: Sizes.p4,
                ),
                decoration: BoxDecoration(
                  color: meta.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: meta.color.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  meta.label,
                  style: TextStyle(
                    color: meta.color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              gapW12,
              Expanded(
                child: Text(
                  meta.description,
                  style: const TextStyle(
                    color: AppColors.purple300,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrustLevelMeta {
  final String label;
  final String description;
  final IconData icon;
  final Color color;

  const _TrustLevelMeta({
    required this.label,
    required this.description,
    required this.icon,
    required this.color,
  });

  static _TrustLevelMeta forLevel(TrustLevel level) {
    return switch (level) {
      TrustLevel.high => const _TrustLevelMeta(
          label: 'Высокий',
          description: 'Проверки мягче, выше бонус к наградам',
          icon: Icons.verified_user,
          color: AppColors.green500,
        ),
      TrustLevel.medium => const _TrustLevelMeta(
          label: 'Средний',
          description: 'Стандартная строгость проверок',
          icon: Icons.shield_outlined,
          color: AppColors.purple400,
        ),
      TrustLevel.low => const _TrustLevelMeta(
          label: 'Низкий',
          description: 'Дополнительные чекпоинты и строже лимиты',
          icon: Icons.warning_amber_rounded,
          color: AppColors.orange400,
        ),
      TrustLevel.suspicious => const _TrustLevelMeta(
          label: 'Под подозрением',
          description: 'Максимальная строгость. Награды урезаны.',
          icon: Icons.report_gmailerrorred,
          color: AppColors.red400,
        ),
    };
  }
}
