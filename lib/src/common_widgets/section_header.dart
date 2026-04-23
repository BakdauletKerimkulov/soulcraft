import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../constants/app_theme.dart';

/// Icon + title row used as a card header across many sections (stats,
/// achievements, notifications, trust indicator, account).
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor = AppColors.purple400,
    this.fontSize = 16,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final Color iconColor;
  final double fontSize;

  /// Optional widget placed on the right side (e.g. chevron, badge).
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        gapW8,
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}
