import 'dart:math';
import 'package:flutter/material.dart';

/// Modular vector avatar built with CustomPainter.
/// Each personality type has a unique look: colors, symbol, outfit.
class CharacterAvatar extends StatelessWidget {
  final String personalityCode; // e.g. "INTJ"
  final String gender; // "male" / "female"
  final String skinTone; // light/medium/tan/dark
  final double size;

  const CharacterAvatar({
    super.key,
    required this.personalityCode,
    this.gender = 'male',
    this.skinTone = 'light',
    this.size = 200,
  });

  @override
  Widget build(BuildContext context) {
    final config = _typeConfigs[personalityCode] ?? _typeConfigs['INTJ']!;
    final skin = _skinColors[skinTone] ?? _skinColors['light']!;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _AvatarPainter(
          config: config,
          isMale: gender == 'male',
          skin: skin,
          size: size,
        ),
      ),
    );
  }
}

class _SkinPalette {
  final Color base;
  final Color shadow;
  const _SkinPalette(this.base, this.shadow);
}

const _skinColors = {
  'light': _SkinPalette(Color(0xFFFFD6BA), Color(0xFFE8B896)),
  'medium': _SkinPalette(Color(0xFFD4A574), Color(0xFFBB8B5E)),
  'tan': _SkinPalette(Color(0xFF8D5524), Color(0xFF7A4920)),
  'dark': _SkinPalette(Color(0xFF5C3A1E), Color(0xFF4A2F18)),
};

class _TypeConfig {
  final Color primary;
  final Color secondary;
  final Color accent;
  final String symbol; // Unicode symbol drawn on outfit
  final int outfitStyle; // 0=robe, 1=armor, 2=cloak, 3=tunic
  const _TypeConfig(this.primary, this.secondary, this.accent, this.symbol, this.outfitStyle);
}

const _typeConfigs = <String, _TypeConfig>{
  // Analysts — purple
  'INTJ': _TypeConfig(Color(0xFF6B3FA0), Color(0xFF4A2D6F), Color(0xFFD4A0FF), '♜', 0),
  'INTP': _TypeConfig(Color(0xFF7B52AB), Color(0xFF5A3D7A), Color(0xFFB388FF), '∞', 0),
  'ENTJ': _TypeConfig(Color(0xFF5C2D91), Color(0xFF3D1F61), Color(0xFFE040FB), '♛', 1),
  'ENTP': _TypeConfig(Color(0xFF8E24AA), Color(0xFF6A1B7B), Color(0xFFEA80FC), '⚡', 2),
  // Diplomats — green
  'INFJ': _TypeConfig(Color(0xFF2E7D32), Color(0xFF1B5E20), Color(0xFFA5D6A7), '✦', 0),
  'INFP': _TypeConfig(Color(0xFF43A047), Color(0xFF2E7D32), Color(0xFFC8E6C9), '♡', 2),
  'ENFJ': _TypeConfig(Color(0xFF1B5E20), Color(0xFF0D3B0F), Color(0xFF81C784), '☀', 1),
  'ENFP': _TypeConfig(Color(0xFF66BB6A), Color(0xFF43A047), Color(0xFFE8F5E9), '✿', 2),
  // Sentinels — blue
  'ISTJ': _TypeConfig(Color(0xFF1565C0), Color(0xFF0D47A1), Color(0xFF90CAF9), '⚙', 1),
  'ISFJ': _TypeConfig(Color(0xFF1976D2), Color(0xFF1565C0), Color(0xFFBBDEFB), '♥', 1),
  'ESTJ': _TypeConfig(Color(0xFF0D47A1), Color(0xFF082E6A), Color(0xFF64B5F6), '⚔', 1),
  'ESFJ': _TypeConfig(Color(0xFF42A5F5), Color(0xFF1E88E5), Color(0xFFE3F2FD), '☆', 2),
  // Explorers — orange
  'ISTP': _TypeConfig(Color(0xFFE65100), Color(0xFFBF360C), Color(0xFFFFCC80), '⚒', 3),
  'ISFP': _TypeConfig(Color(0xFFF57C00), Color(0xFFE65100), Color(0xFFFFE0B2), '🎵', 3),
  'ESTP': _TypeConfig(Color(0xFFBF360C), Color(0xFF8E2505), Color(0xFFFF8A65), '⚡', 1),
  'ESFP': _TypeConfig(Color(0xFFFF9800), Color(0xFFF57C00), Color(0xFFFFF3E0), '★', 3),
};

class _AvatarPainter extends CustomPainter {
  final _TypeConfig config;
  final bool isMale;
  final _SkinPalette skin;
  final double size;

  _AvatarPainter({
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
    // Head oval
    final headRect = Rect.fromCenter(
      center: Offset(cx, h * 0.27),
      width: w * 0.28,
      height: h * 0.22,
    );
    canvas.drawOval(headRect, Paint()..color = skin.base);
    // Ears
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
      // Short hair
      final hairPath = Path();
      hairPath.moveTo(cx - w * 0.15, h * 0.27);
      hairPath.quadraticBezierTo(cx - w * 0.16, h * 0.15, cx, h * 0.14);
      hairPath.quadraticBezierTo(cx + w * 0.16, h * 0.15, cx + w * 0.15, h * 0.27);
      hairPath.quadraticBezierTo(cx + w * 0.14, h * 0.18, cx, h * 0.17);
      hairPath.quadraticBezierTo(cx - w * 0.14, h * 0.18, cx - w * 0.15, h * 0.27);
      canvas.drawPath(hairPath, hairPaint);
    } else {
      // Long hair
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
  bool shouldRepaint(covariant _AvatarPainter old) =>
      old.config != config || old.isMale != isMale || old.skin != skin;
}
