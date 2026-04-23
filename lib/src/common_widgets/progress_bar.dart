import 'package:flutter/material.dart';

import '../constants/app_theme.dart';

class ProgressBar extends StatelessWidget {
  final double value; // 0..1
  final double height;
  final List<Color>? colors;
  const ProgressBar({super.key, required this.value, this.height = 8, this.colors});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: Container(
        height: height,
        color: const Color(0x803B0764),
        child: Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: value.clamp(0, 1),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: colors ?? [AppColors.purple500, AppColors.indigo],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
