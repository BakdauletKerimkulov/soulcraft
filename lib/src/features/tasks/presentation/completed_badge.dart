import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';

/// Green "Выполнено" badge shown on completed task/habit cards.
class CompletedBadge extends StatelessWidget {
  const CompletedBadge({
    super.key,
    this.label,
  });

  /// Override the default "Выполнено" label (e.g. "Выполнено сегодня").
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: Sizes.p12),
      decoration: BoxDecoration(
        color: AppColors.green500.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, color: AppColors.green500, size: 18),
          gapW8,
          Text(
            label ?? 'Выполнено'.hardcoded,
            style: const TextStyle(
              color: AppColors.green500,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
