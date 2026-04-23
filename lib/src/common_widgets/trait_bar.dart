import 'package:flutter/material.dart';
import '../constants/app_sizes.dart';

/// Reusable 16personalities-style trait bar.
///
/// [leftLabel] / [rightLabel] — trait names on each side.
/// [pctLeft] — 0-100, how strongly the LEFT trait dominates.
///   >50 = left dominates, <50 = right dominates.
/// [color] — bar accent color.
class TraitBar extends StatelessWidget {
  final String leftLabel;
  final String rightLabel;
  final double pctLeft;
  final Color color;

  const TraitBar({
    super.key,
    required this.leftLabel,
    required this.rightLabel,
    required this.pctLeft,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isLeft = pctLeft >= 50;
    final displayPct = isLeft ? pctLeft : (100 - pctLeft);
    final label = isLeft ? leftLabel : rightLabel;
    final dotFraction = pctLeft / 100;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        children: [
          Text(
            '${displayPct.round()}% $label',
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              SizedBox(
                width: 95,
                child: Text(leftLabel,
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                    textAlign: TextAlign.right),
              ),
              gapW8,
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final barWidth = constraints.maxWidth;
                    final dotX =
                        (dotFraction * barWidth).clamp(7.0, barWidth - 7.0);
                    return SizedBox(
                      height: 14,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // Left portion (left trait territory)
                          Positioned(
                            left: 0,
                            top: 0,
                            width: dotX,
                            height: 14,
                            child: Container(
                              decoration: BoxDecoration(
                                color:
                                    isLeft ? color : color.withValues(alpha: 0.3),
                                borderRadius: const BorderRadius.horizontal(
                                    left: Radius.circular(7)),
                              ),
                            ),
                          ),
                          // Right portion (right trait territory)
                          Positioned(
                            left: dotX,
                            top: 0,
                            width: barWidth - dotX,
                            height: 14,
                            child: Container(
                              decoration: BoxDecoration(
                                color:
                                    isLeft ? color.withValues(alpha: 0.3) : color,
                                borderRadius: const BorderRadius.horizontal(
                                    right: Radius.circular(7)),
                              ),
                            ),
                          ),
                          // Dot indicator
                          Positioned(
                            left: dotX - 7,
                            top: 0,
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: color, width: 2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              gapW8,
              SizedBox(
                width: 95,
                child: Text(rightLabel,
                    style: const TextStyle(color: Colors.white54, fontSize: 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
