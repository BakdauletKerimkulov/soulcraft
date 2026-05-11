import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';

/// Green "Выполнено" badge shown on completed task/habit cards.
/// Plays a one-shot elastic scale animation on first build.
class CompletedBadge extends StatefulWidget {
  const CompletedBadge({
    super.key,
    this.label,
  });

  /// Override the default "Выполнено" label (e.g. "Выполнено сегодня").
  final String? label;

  @override
  State<CompletedBadge> createState() => _CompletedBadgeState();
}

class _CompletedBadgeState extends State<CompletedBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 500),
  );
  late final Animation<double> _scale = CurvedAnimation(
    parent: _ctrl,
    curve: Curves.elasticOut,
  );

  @override
  void initState() {
    super.initState();
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Container(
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
              widget.label ?? 'Выполнено'.hardcoded,
              style: const TextStyle(
                color: AppColors.green500,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
