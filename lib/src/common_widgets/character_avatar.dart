import 'package:flutter/material.dart';

import 'avatar_config.dart';
import 'avatar_painter.dart';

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
    final config = avatarTypeConfigs[personalityCode] ?? avatarTypeConfigs['INTJ']!;
    final skin = skinColors[skinTone] ?? skinColors['light']!;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: AvatarPainter(
          config: config,
          isMale: gender == 'male',
          skin: skin,
          size: size,
        ),
      ),
    );
  }
}
