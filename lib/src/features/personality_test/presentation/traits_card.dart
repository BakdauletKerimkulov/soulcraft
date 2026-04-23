import 'package:flutter/material.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/trait_bar.dart';

class TraitsCard extends StatelessWidget {
  final Map<String, double> pct;

  const TraitsCard({super.key, required this.pct});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ваши черты'.hardcoded,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          TraitBar(leftLabel: 'Экстраверт'.hardcoded, rightLabel: 'Интроверт'.hardcoded, pctLeft: pct['E']!, color: const Color(0xFF4298B4)),
          TraitBar(leftLabel: 'Интуитивный'.hardcoded, rightLabel: 'Наблюдательный'.hardcoded, pctLeft: pct['O']!, color: const Color(0xFFE4AE3A)),
          TraitBar(leftLabel: 'Думающий'.hardcoded, rightLabel: 'Чувствующий'.hardcoded, pctLeft: 100 - pct['A']!, color: const Color(0xFF33A474)),
          TraitBar(leftLabel: 'Судящий'.hardcoded, rightLabel: 'Ищущий'.hardcoded, pctLeft: pct['C']!, color: const Color(0xFF88619A)),
          TraitBar(leftLabel: 'Уверенный'.hardcoded, rightLabel: 'Турбулентный'.hardcoded, pctLeft: 100 - pct['N']!, color: const Color(0xFFf25E62)),
        ],
      ),
    );
  }
}
