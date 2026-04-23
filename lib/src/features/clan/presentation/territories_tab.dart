import 'package:flutter/material.dart';
import 'territory_card.dart';

class TerritoriesTab extends StatelessWidget {
  const TerritoriesTab({super.key});

  static const _territories = [
    ('Северные горы', true, 100, '+10% к опыту'),
    ('Лесные просторы', true, 100, '+5% к монетам'),
    ('Восточные равнины', false, 65, ''),
    ('Древний храм', false, 30, ''),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 100),
      children: _territories
          .map((t) => TerritoryCard(
                name: t.$1,
                captured: t.$2,
                progress: t.$3,
                bonus: t.$4,
              ))
          .toList(),
    );
  }
}
