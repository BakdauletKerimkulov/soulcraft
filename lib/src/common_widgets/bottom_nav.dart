import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_sizes.dart';
import '../constants/app_theme.dart';

class AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const AppShell({super.key, required this.navigationShell});

  static const _items = [
    (icon: Icons.home_outlined, label: 'Дом'),
    (icon: Icons.track_changes, label: 'Задания'),
    (icon: Icons.shopping_bag_outlined, label: 'Магазин'),
    (icon: Icons.groups_outlined, label: 'Клан'),
    (icon: Icons.person_outline, label: 'Герой'),
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: false,
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.slate900.withValues(alpha: 0.95),
          border: Border(
            top: BorderSide(color: AppColors.purple500.withValues(alpha: 0.3)),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: Sizes.p6,
              horizontal: Sizes.p4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_items.length, (i) {
                final it = _items[i];
                final active = i == currentIndex;
                final color = active ? AppColors.purple400 : AppColors.slate400;
                return Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => navigationShell.goBranch(
                      i,
                      initialLocation: i == currentIndex,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: Sizes.p8),
                      decoration: BoxDecoration(
                        color: active
                            ? AppColors.primary.withValues(alpha: 0.2)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(it.icon, color: color, size: 22),
                          const SizedBox(height: 2),
                          Text(
                            it.label,
                            style: TextStyle(color: color, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
