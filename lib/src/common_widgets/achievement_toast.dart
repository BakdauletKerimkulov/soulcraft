import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../constants/app_theme.dart';
import '../localization/string_hardcoded.dart';
import 'glass_card.dart';

/// Shows a gold-bordered toast sliding in from the top for achievement unlocks.
class AchievementToast {
  AchievementToast._();

  static void show(
    BuildContext context, {
    required String emoji,
    required String title,
  }) {
    final overlay = Overlay.of(context);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _Toast(
        emoji: emoji,
        title: title,
        onDone: () => entry.remove(),
      ),
    );
    overlay.insert(entry);
  }
}

class _Toast extends StatefulWidget {
  const _Toast({
    required this.emoji,
    required this.title,
    required this.onDone,
  });

  final String emoji;
  final String title;
  final VoidCallback onDone;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  late final Animation<Offset> _slide = TweenSequence<Offset>([
    // Slide in (0→15%)
    TweenSequenceItem(
      tween: Tween(
        begin: const Offset(0, -1.5),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 15,
    ),
    // Hold (15→75%)
    TweenSequenceItem(
      tween: ConstantTween(Offset.zero),
      weight: 60,
    ),
    // Slide out (75→100%)
    TweenSequenceItem(
      tween: Tween(
        begin: Offset.zero,
        end: const Offset(0, -1.5),
      ).chain(CurveTween(curve: Curves.easeIn)),
      weight: 25,
    ),
  ]).animate(_ctrl);

  @override
  void initState() {
    super.initState();
    _ctrl.forward().whenComplete(widget.onDone);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top + Sizes.p12;

    return Positioned(
      top: top,
      left: Sizes.p16,
      right: Sizes.p16,
      child: SlideTransition(
        position: _slide,
        child: GlassCard(
          padding: const EdgeInsets.symmetric(
            horizontal: Sizes.p16,
            vertical: Sizes.p12,
          ),
          gradient: const [Color(0xCC3B0764), Color(0xCC1E1B4B)],
          borderColor: AppColors.amber400.withValues(alpha: 0.6),
          radius: 16,
          child: Row(
            children: [
              Text(widget.emoji, style: const TextStyle(fontSize: 28)),
              gapW12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Достижение разблокировано!'.hardcoded,
                      style: TextStyle(
                        color: AppColors.amber400,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    gapH4,
                    Text(
                      widget.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
