import 'package:flutter/material.dart';

import '../../../constants/app_theme.dart';
import 'character_model.dart';

/// Character stat categories used for display and serialization.
enum StatType {
  focus,
  communication,
  creativity,
  physical,
  family;

  String get emoji => switch (this) {
        focus => '🎯',
        communication => '💬',
        creativity => '🎨',
        physical => '💪',
        family => '❤️',
      };

  String get label => switch (this) {
        focus => 'Фокус',
        communication => 'Коммуникация',
        creativity => 'Креативность',
        physical => 'Физическая активность',
        family => 'Семейные ценности',
      };

  Color get color => switch (this) {
        focus => AppColors.primary,
        communication => AppColors.blue500,
        creativity => AppColors.pink500,
        physical => AppColors.green500,
        family => AppColors.amber400,
      };

  /// Parse a server field name like `"focus"` into a [StatType].
  /// Returns `null` for unknown values.
  static StatType? tryFromName(String name) {
    for (final v in values) {
      if (v.name == name) return v;
    }
    return null;
  }

  /// Read the matching value from a [Stats] object.
  int valueOf(Stats stats) => switch (this) {
        focus => stats.focus,
        communication => stats.communication,
        creativity => stats.creativity,
        physical => stats.physical,
        family => stats.family,
      };
}
