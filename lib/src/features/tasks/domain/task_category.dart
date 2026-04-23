import 'dart:ui';

import '../../../constants/app_theme.dart';

/// Task category — maps 1:1 to character stats.
enum TaskCategory {
  focus,
  communication,
  creativity,
  health,
  family;

  String get label => switch (this) {
        focus => 'Фокус',
        communication => 'Коммуникация',
        creativity => 'Креативность',
        health => 'Здоровье',
        family => 'Семейные ценности',
      };

  /// Background color for badges/pills (20% opacity).
  Color get bgColor => switch (this) {
        focus => AppColors.primary.withValues(alpha: 0.2),
        communication => AppColors.blue500.withValues(alpha: 0.2),
        creativity => AppColors.pink500.withValues(alpha: 0.2),
        health => AppColors.green500.withValues(alpha: 0.2),
        family => AppColors.amber400.withValues(alpha: 0.2),
      };

  /// Foreground/text color for badges/pills.
  Color get textColor => switch (this) {
        focus => AppColors.purple300,
        communication => AppColors.blue300,
        creativity => const Color(0xFFF9A8D4),
        health => AppColors.green300,
        family => AppColors.amber400,
      };
}
