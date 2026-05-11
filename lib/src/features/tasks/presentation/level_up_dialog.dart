import 'package:flutter/material.dart';

import '../../../common_widgets/celebration_overlay.dart';
import '../../character/domain/stat_type.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../common_widgets/gradient_button.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';

/// Celebration modal shown after a task completion that bumped the user's
/// level. Optional [statBoosted] is a server stat field name
/// (`focus` / `communication` / `creativity` / `physical` / `family`) —
/// rendered as a Russian label if present.
Future<void> showLevelUpDialog(
  BuildContext context, {
  required int newLevel,
  String? statBoosted,
}) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.75),
    builder: (ctx) => _LevelUpDialog(
      newLevel: newLevel,
      statBoosted: statBoosted,
    ),
  );
}


class _LevelUpDialog extends StatefulWidget {
  final int newLevel;
  final String? statBoosted;

  const _LevelUpDialog({required this.newLevel, required this.statBoosted});

  @override
  State<_LevelUpDialog> createState() => _LevelUpDialogState();
}

class _LevelUpDialogState extends State<_LevelUpDialog>
    with TickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  late final AnimationController _fadeCtrl;
  late final Animation<double> _statPillFade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _scale = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _ctrl.forward();

    // Staggered fade-in for stat pill.
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _statPillFade = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _fadeCtrl.forward();
    });

    // Fire confetti behind the dialog.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) CelebrationOverlay.show(context);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final boostLabel = widget.statBoosted == null
        ? null
        : StatType.tryFromName(widget.statBoosted!)?.label;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(Sizes.p24),
      child: GlassCard(
        padding: const EdgeInsets.all(Sizes.p24),
        gradient: const [Color(0xCC7C3AED), Color(0xCC4338CA)],
        borderColor: AppColors.yellow400.withValues(alpha: 0.6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
              scale: _scale,
              child: Container(
                width: Sizes.p130,
                height: Sizes.p130,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.yellow400, AppColors.orange400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.yellow400.withValues(alpha: 0.5),
                      blurRadius: 30,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '${widget.newLevel}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
            ),
            gapH24,
            Text(
              'Новый уровень!'.hardcoded,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
            gapH4,
            Text(
              'Ты достиг уровня ${widget.newLevel}'.hardcoded,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.purple200,
                fontSize: 15,
                height: 1.4,
              ),
            ),
            if (boostLabel != null) ...[
              gapH16,
              FadeTransition(
                opacity: _statPillFade,
                child: _StatPill(label: boostLabel),
              ),
            ],
            gapH24,
            SizedBox(
              width: double.infinity,
              child: GradientButton(
                onPressed: () => Navigator.of(context).pop(),
                padding: const EdgeInsets.symmetric(vertical: Sizes.p16),
                child: Text(
                  'Продолжить'.hardcoded,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Sizes.p16,
        vertical: Sizes.p8,
      ),
      decoration: BoxDecoration(
        color: AppColors.green500.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.green500.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.trending_up, color: AppColors.green300, size: 18),
          gapW8,
          Text(
            '$label +1'.hardcoded,
            style: const TextStyle(
              color: AppColors.green300,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
