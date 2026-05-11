import 'package:flutter/material.dart';

/// Floating "+XP" / "+Coins" text that animates upward with fade-out.
///
/// Usage: place in a Stack and call [show] via a GlobalKey, or use the static
/// helper [AnimatedRewardText.showOverlay] to display it as an overlay at a
/// given position.
class AnimatedRewardText extends StatefulWidget {
  const AnimatedRewardText({
    super.key,
    required this.text,
    this.color = Colors.white,
    this.fontSize = 18,
    this.duration = const Duration(milliseconds: 900),
  });

  final String text;
  final Color color;
  final double fontSize;
  final Duration duration;

  /// Shows a floating reward text as an overlay entry at [position].
  static void showOverlay(
    BuildContext context, {
    required String text,
    required Offset position,
    Color color = Colors.white,
  }) {
    final overlay = Overlay.of(context);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _OverlayRewardText(
        text: text,
        position: position,
        color: color,
        onDone: () => entry.remove(),
      ),
    );
    overlay.insert(entry);
  }

  @override
  State<AnimatedRewardText> createState() => _AnimatedRewardTextState();
}

class _AnimatedRewardTextState extends State<AnimatedRewardText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  late final Animation<Offset> _slide = Tween<Offset>(
    begin: Offset.zero,
    end: const Offset(0, -1.5),
  ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

  late final Animation<double> _fade = Tween<double>(
    begin: 1.0,
    end: 0.0,
  ).animate(CurvedAnimation(
    parent: _ctrl,
    curve: const Interval(0.5, 1.0),
  ));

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
    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _fade,
        child: Text(
          widget.text,
          style: TextStyle(
            color: widget.color,
            fontSize: widget.fontSize,
            fontWeight: FontWeight.bold,
            shadows: const [Shadow(blurRadius: 8, color: Colors.black54)],
          ),
        ),
      ),
    );
  }
}

/// Internal widget used by [AnimatedRewardText.showOverlay].
class _OverlayRewardText extends StatefulWidget {
  const _OverlayRewardText({
    required this.text,
    required this.position,
    required this.color,
    required this.onDone,
  });

  final String text;
  final Offset position;
  final Color color;
  final VoidCallback onDone;

  @override
  State<_OverlayRewardText> createState() => _OverlayRewardTextState();
}

class _OverlayRewardTextState extends State<_OverlayRewardText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  late final Animation<double> _offsetY = Tween<double>(
    begin: 0,
    end: -60,
  ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

  late final Animation<double> _opacity = Tween<double>(
    begin: 1.0,
    end: 0.0,
  ).animate(CurvedAnimation(
    parent: _ctrl,
    curve: const Interval(0.5, 1.0),
  ));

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
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Positioned(
        left: widget.position.dx,
        top: widget.position.dy + _offsetY.value,
        child: Opacity(
          opacity: _opacity.value,
          child: Text(
            widget.text,
            style: TextStyle(
              color: widget.color,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              shadows: const [Shadow(blurRadius: 8, color: Colors.black54)],
            ),
          ),
        ),
      ),
    );
  }
}
