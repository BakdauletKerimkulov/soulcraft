import 'package:flutter/material.dart';
import '../../../localization/string_hardcoded.dart';
import 'plan_card.dart';

class PlanSelector extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const PlanSelector({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  static final plans = [
    ('Месяц'.hardcoded, 399, null),
    ('3 месяца'.hardcoded, 299, 'Скидка 25%'.hardcoded),
    ('Год'.hardcoded, 199, 'Скидка 50%'.hardcoded),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Выберите план'.hardcoded,
            style: const TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ...plans.asMap().entries.map((e) {
          final i = e.key;
          final p = e.value;
          return PlanCard(
            name: p.$1,
            price: p.$2,
            discount: p.$3,
            isSelected: i == selectedIndex,
            onTap: () => onSelect(i),
          );
        }),
      ],
    );
  }
}
