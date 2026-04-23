import 'dart:ui';

/// Available skin tones for character avatar.
enum SkinTone {
  light(Color(0xFFFFD6BA)),
  medium(Color(0xFFD4A574)),
  tan(Color(0xFF8D5524)),
  dark(Color(0xFF3D2817));

  const SkinTone(this.color);
  final Color color;
}
