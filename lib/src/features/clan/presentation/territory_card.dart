import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/progress_bar.dart';
import '../../../localization/string_hardcoded.dart';

class TerritoryCard extends StatelessWidget {
  const TerritoryCard({
    super.key,
    required this.name,
    required this.captured,
    required this.progress,
    required this.bonus,
  });

  final String name;
  final bool captured;
  final int progress;
  final String bonus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p10),
      child: GlassCard(
        gradient: captured
            ? [const Color(0x4D14532D), const Color(0x4D064E3B)]
            : null,
        borderColor: captured
            ? AppColors.green500.withValues(alpha: 0.3)
            : AppColors.primary.withValues(alpha: 0.3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      if (captured)
                        Text(bonus,
                            style: const TextStyle(
                                color: AppColors.green300, fontSize: 12))
                      else
                        Text('В процессе'.hardcoded,
                            style: const TextStyle(
                                color: AppColors.orange400, fontSize: 12)),
                    ],
                  ),
                ),
                Text(captured ? '✅' : '🗺️',
                    style: const TextStyle(fontSize: 22)),
              ],
            ),
            if (!captured) ...[
              const SizedBox(height: 10),
              ProgressBar(
                value: progress / 100,
                colors: const [AppColors.indigo, AppColors.blue500],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
