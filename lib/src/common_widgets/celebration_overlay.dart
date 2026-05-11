import 'dart:math';
import 'package:flutter/material.dart';

import '../constants/app_theme.dart';

/// Shows a brief confetti-burst overlay over the current screen.
/// Pure Flutter — no external packages needed.
class CelebrationOverlay {
  CelebrationOverlay._();

  static void show(BuildContext context) {
    final overlay = Overlay.of(context);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _ConfettiBurst(onDone: () => entry.remove()),
    );
    overlay.insert(entry);
  }
}

class _ConfettiBurst extends StatefulWidget {
  const _ConfettiBurst({required this.onDone});
  final VoidCallback onDone;

  @override
  State<_ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<_ConfettiBurst>
    with SingleTickerProviderStateMixin {
  static const _particleCount = 30;
  static const _duration = Duration(milliseconds: 1200);
  static const _colors = [
    AppColors.yellow400,
    AppColors.green500,
    AppColors.purple400,
    AppColors.orange400,
    AppColors.blue300,
    AppColors.pink500,
  ];

  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: _duration,
  );

  late final List<_Particle> _particles;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _particles = List.generate(_particleCount, (_) => _Particle(_rng));
    _ctrl.forward().whenComplete(widget.onDone);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) {
          return CustomPaint(
            size: size,
            painter: _ConfettiPainter(
              particles: _particles,
              progress: _ctrl.value,
              colors: _colors,
              screenSize: size,
            ),
          );
        },
      ),
    );
  }
}

class _Particle {
  _Particle(Random rng)
      : angle = rng.nextDouble() * 2 * pi,
        speed = 200 + rng.nextDouble() * 400,
        rotationSpeed = rng.nextDouble() * 4 - 2,
        size = 4 + rng.nextDouble() * 6,
        colorIndex = rng.nextInt(6);

  final double angle;
  final double speed;
  final double rotationSpeed;
  final double size;
  final int colorIndex;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({
    required this.particles,
    required this.progress,
    required this.colors,
    required this.screenSize,
  });

  final List<_Particle> particles;
  final double progress;
  final List<Color> colors;
  final Size screenSize;

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = screenSize.width / 2;
    final centerY = screenSize.height * 0.35;
    final opacity = (1.0 - progress).clamp(0.0, 1.0);

    for (final p in particles) {
      final t = Curves.easeOut.transform(progress);
      final dx = centerX + cos(p.angle) * p.speed * t;
      final dy = centerY + sin(p.angle) * p.speed * t + 200 * t * t;

      final paint = Paint()
        ..color = colors[p.colorIndex].withValues(alpha: opacity)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(dx, dy);
      canvas.rotate(p.rotationSpeed * progress * pi);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.6),
          const Radius.circular(1),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.progress != progress;
}
