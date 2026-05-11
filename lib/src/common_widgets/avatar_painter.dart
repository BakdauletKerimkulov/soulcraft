import 'dart:math';
import 'package:flutter/material.dart';

import 'avatar_config.dart';

class AvatarPainter extends CustomPainter {
  final AvatarTypeConfig config;
  final bool isMale;
  final AvatarSkinPalette skin;
  final double size;

  AvatarPainter({
    required this.config,
    required this.isMale,
    required this.skin,
    required this.size,
  });

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width;
    final h = s.height;
    final cx = w / 2;

    // Background circle
    canvas.drawCircle(
      Offset(cx, h * 0.48),
      w * 0.46,
      Paint()..color = config.primary.withValues(alpha: 0.15),
    );
    canvas.drawCircle(
      Offset(cx, h * 0.48),
      w * 0.38,
      Paint()..color = config.primary.withValues(alpha: 0.1),
    );

    // Body / outfit
    _drawBody(canvas, w, h, cx);

    // Neck
    canvas.drawRect(
      Rect.fromCenter(center: Offset(cx, h * 0.38), width: w * 0.12, height: h * 0.06),
      Paint()..color = skin.base,
    );

    // Head
    _drawHead(canvas, w, h, cx);

    // Hair
    _drawHair(canvas, w, h, cx);

    // Face
    _drawFace(canvas, w, h, cx);

    // Symbol on outfit
    _drawSymbol(canvas, w, h, cx);
  }

  void _drawBody(Canvas canvas, double w, double h, double cx) {
    final bodyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [config.primary, config.secondary],
      ).createShader(Rect.fromLTWH(0, h * 0.4, w, h * 0.6));

    final bodyPath = Path();

    switch (config.outfitStyle) {
      case 0: // Robe
        bodyPath.moveTo(cx - w * 0.22, h * 0.41);
        bodyPath.quadraticBezierTo(cx - w * 0.35, h * 0.6, cx - w * 0.3, h);
        bodyPath.lineTo(cx + w * 0.3, h);
        bodyPath.quadraticBezierTo(cx + w * 0.35, h * 0.6, cx + w * 0.22, h * 0.41);
        bodyPath.close();
        break;
      case 1: // Armor
        bodyPath.moveTo(cx - w * 0.24, h * 0.41);
        bodyPath.lineTo(cx - w * 0.32, h * 0.55);
        bodyPath.lineTo(cx - w * 0.28, h);
        bodyPath.lineTo(cx + w * 0.28, h);
        bodyPath.lineTo(cx + w * 0.32, h * 0.55);
        bodyPath.lineTo(cx + w * 0.24, h * 0.41);
        bodyPath.close();
        // Shoulders
        canvas.drawCircle(
          Offset(cx - w * 0.26, h * 0.44),
          w * 0.06,
          Paint()..color = config.accent.withValues(alpha: 0.6),
        );
        canvas.drawCircle(
          Offset(cx + w * 0.26, h * 0.44),
          w * 0.06,
          Paint()..color = config.accent.withValues(alpha: 0.6),
        );
        break;
      case 2: // Cloak
        bodyPath.moveTo(cx - w * 0.2, h * 0.41);
        bodyPath.quadraticBezierTo(cx - w * 0.4, h * 0.5, cx - w * 0.35, h);
        bodyPath.lineTo(cx + w * 0.35, h);
        bodyPath.quadraticBezierTo(cx + w * 0.4, h * 0.5, cx + w * 0.2, h * 0.41);
        bodyPath.close();
        break;
      case 3: // Tunic
        bodyPath.moveTo(cx - w * 0.2, h * 0.41);
        bodyPath.lineTo(cx - w * 0.25, h * 0.7);
        bodyPath.lineTo(cx - w * 0.22, h);
        bodyPath.lineTo(cx + w * 0.22, h);
        bodyPath.lineTo(cx + w * 0.25, h * 0.7);
        bodyPath.lineTo(cx + w * 0.2, h * 0.41);
        bodyPath.close();
        break;
    }

    canvas.drawPath(bodyPath, bodyPaint);

    // Belt / accent line
    canvas.drawLine(
      Offset(cx - w * 0.22, h * 0.58),
      Offset(cx + w * 0.22, h * 0.58),
      Paint()
        ..color = config.accent
        ..strokeWidth = w * 0.015
        ..strokeCap = StrokeCap.round,
    );
  }

  void _drawHead(Canvas canvas, double w, double h, double cx) {
    final headRect = Rect.fromCenter(
      center: Offset(cx, h * 0.27),
      width: w * 0.28,
      height: h * 0.22,
    );
    canvas.drawOval(headRect, Paint()..color = skin.base);
    canvas.drawCircle(
      Offset(cx - w * 0.14, h * 0.28),
      w * 0.035,
      Paint()..color = skin.shadow,
    );
    canvas.drawCircle(
      Offset(cx + w * 0.14, h * 0.28),
      w * 0.035,
      Paint()..color = skin.shadow,
    );
  }

  void _drawHair(Canvas canvas, double w, double h, double cx) {
    final hairColor = isMale ? const Color(0xFF3E2723) : const Color(0xFF5D4037);
    final hairPaint = Paint()..color = hairColor;

    if (isMale) {
      final hairPath = Path();
      hairPath.moveTo(cx - w * 0.15, h * 0.27);
      hairPath.quadraticBezierTo(cx - w * 0.16, h * 0.15, cx, h * 0.14);
      hairPath.quadraticBezierTo(cx + w * 0.16, h * 0.15, cx + w * 0.15, h * 0.27);
      hairPath.quadraticBezierTo(cx + w * 0.14, h * 0.18, cx, h * 0.17);
      hairPath.quadraticBezierTo(cx - w * 0.14, h * 0.18, cx - w * 0.15, h * 0.27);
      canvas.drawPath(hairPath, hairPaint);
    } else {
      final hairPath = Path();
      hairPath.moveTo(cx - w * 0.16, h * 0.28);
      hairPath.quadraticBezierTo(cx - w * 0.18, h * 0.14, cx, h * 0.13);
      hairPath.quadraticBezierTo(cx + w * 0.18, h * 0.14, cx + w * 0.16, h * 0.28);
      hairPath.quadraticBezierTo(cx + w * 0.14, h * 0.17, cx, h * 0.16);
      hairPath.quadraticBezierTo(cx - w * 0.14, h * 0.17, cx - w * 0.16, h * 0.28);
      canvas.drawPath(hairPath, hairPaint);
      // Side hair strands
      canvas.drawPath(
        Path()
          ..moveTo(cx - w * 0.15, h * 0.22)
          ..quadraticBezierTo(cx - w * 0.22, h * 0.35, cx - w * 0.18, h * 0.48),
        Paint()
          ..color = hairColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.05
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawPath(
        Path()
          ..moveTo(cx + w * 0.15, h * 0.22)
          ..quadraticBezierTo(cx + w * 0.22, h * 0.35, cx + w * 0.18, h * 0.48),
        Paint()
          ..color = hairColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.05
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  void _drawFace(Canvas canvas, double w, double h, double cx) {
    final eyeY = h * 0.26;
    final eyeSpacing = w * 0.06;

    // Eyes
    canvas.drawCircle(
      Offset(cx - eyeSpacing, eyeY),
      w * 0.025,
      Paint()..color = const Color(0xFF263238),
    );
    canvas.drawCircle(
      Offset(cx + eyeSpacing, eyeY),
      w * 0.025,
      Paint()..color = const Color(0xFF263238),
    );
    // Eye highlights
    canvas.drawCircle(
      Offset(cx - eyeSpacing + w * 0.008, eyeY - w * 0.008),
      w * 0.008,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      Offset(cx + eyeSpacing + w * 0.008, eyeY - w * 0.008),
      w * 0.008,
      Paint()..color = Colors.white,
    );

    // Eyebrows
    canvas.drawLine(
      Offset(cx - eyeSpacing - w * 0.025, eyeY - w * 0.04),
      Offset(cx - eyeSpacing + w * 0.025, eyeY - w * 0.045),
      Paint()
        ..color = const Color(0xFF4E342E)
        ..strokeWidth = w * 0.012
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(cx + eyeSpacing - w * 0.025, eyeY - w * 0.045),
      Offset(cx + eyeSpacing + w * 0.025, eyeY - w * 0.04),
      Paint()
        ..color = const Color(0xFF4E342E)
        ..strokeWidth = w * 0.012
        ..strokeCap = StrokeCap.round,
    );

    // Mouth - slight smile
    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx, h * 0.31), width: w * 0.08, height: w * 0.05),
      0.1,
      pi * 0.8,
      false,
      Paint()
        ..color = const Color(0xFFD7837F)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.012
        ..strokeCap = StrokeCap.round,
    );

    // Blush
    canvas.drawCircle(
      Offset(cx - w * 0.09, h * 0.30),
      w * 0.025,
      Paint()..color = const Color(0xFFFFAB91).withValues(alpha: 0.4),
    );
    canvas.drawCircle(
      Offset(cx + w * 0.09, h * 0.30),
      w * 0.025,
      Paint()..color = const Color(0xFFFFAB91).withValues(alpha: 0.4),
    );
  }

  void _drawSymbol(Canvas canvas, double w, double h, double cx) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: config.symbol,
        style: TextStyle(
          fontSize: w * 0.12,
          color: config.accent,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(cx - textPainter.width / 2, h * 0.63 - textPainter.height / 2),
    );

    // Glow behind symbol
    canvas.drawCircle(
      Offset(cx, h * 0.63),
      w * 0.08,
      Paint()..color = config.accent.withValues(alpha: 0.15),
    );
  }

  @override
  bool shouldRepaint(covariant AvatarPainter old) =>
      old.config != config || old.isMale != isMale || old.skin != skin;
}
