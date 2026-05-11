import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';

class FocusAspectCard extends StatelessWidget {
  final String emoji;
  final String name;
  final String description;
  final Color color;
  final double score;
  final bool isWeak;
  final bool isSelected;
  final VoidCallback onTap;

  const FocusAspectCard({
    super.key,
    required this.emoji,
    required this.name,
    required this.description,
    required this.color,
    required this.score,
    required this.isWeak,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(Sizes.p16),
          decoration: BoxDecoration(
            gradient: isSelected
                ? LinearGradient(colors: [
                    color.withValues(alpha: 0.3),
                    color.withValues(alpha: 0.15),
                  ])
                : null,
            color: isSelected ? null : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected
                  ? color
                  : AppColors.primary.withValues(alpha: 0.2),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Text(name,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15)),
                        if (isWeak)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: Sizes.p6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.orange400.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text('Слабая'.hardcoded,
                                style: const TextStyle(
                                    color: AppColors.orange400,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold)),
                          ),
                      ],
                    ),
                    gapH4,
                    Text(description,
                        style: const TextStyle(
                            color: AppColors.purple300, fontSize: 12)),
                    gapH8,
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: SizedBox(
                              height: 6,
                              child: Stack(
                                children: [
                                  Container(color: Colors.white.withValues(alpha: 0.1)),
                                  FractionallySizedBox(
                                    widthFactor: score / 100,
                                    child: Container(color: color),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        gapW8,
                        Text('${score.round()}%',
                            style: TextStyle(
                                color: color,
                                fontSize: 12,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
              if (isSelected)
                const Icon(Icons.check_circle,
                    color: AppColors.green500, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
