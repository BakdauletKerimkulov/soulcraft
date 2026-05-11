import 'package:flutter/material.dart';

class AvatarSkinPalette {
  final Color base;
  final Color shadow;
  const AvatarSkinPalette(this.base, this.shadow);
}

const skinColors = <String, AvatarSkinPalette>{
  'light': AvatarSkinPalette(Color(0xFFFFD6BA), Color(0xFFE8B896)),
  'medium': AvatarSkinPalette(Color(0xFFD4A574), Color(0xFFBB8B5E)),
  'tan': AvatarSkinPalette(Color(0xFF8D5524), Color(0xFF7A4920)),
  'dark': AvatarSkinPalette(Color(0xFF5C3A1E), Color(0xFF4A2F18)),
};

class AvatarTypeConfig {
  final Color primary;
  final Color secondary;
  final Color accent;
  final String symbol;
  final int outfitStyle; // 0=robe, 1=armor, 2=cloak, 3=tunic
  const AvatarTypeConfig(this.primary, this.secondary, this.accent, this.symbol, this.outfitStyle);
}

const avatarTypeConfigs = <String, AvatarTypeConfig>{
  // Analysts — purple
  'INTJ': AvatarTypeConfig(Color(0xFF6B3FA0), Color(0xFF4A2D6F), Color(0xFFD4A0FF), '♜', 0),
  'INTP': AvatarTypeConfig(Color(0xFF7B52AB), Color(0xFF5A3D7A), Color(0xFFB388FF), '∞', 0),
  'ENTJ': AvatarTypeConfig(Color(0xFF5C2D91), Color(0xFF3D1F61), Color(0xFFE040FB), '♛', 1),
  'ENTP': AvatarTypeConfig(Color(0xFF8E24AA), Color(0xFF6A1B7B), Color(0xFFEA80FC), '⚡', 2),
  // Diplomats — green
  'INFJ': AvatarTypeConfig(Color(0xFF2E7D32), Color(0xFF1B5E20), Color(0xFFA5D6A7), '✦', 0),
  'INFP': AvatarTypeConfig(Color(0xFF43A047), Color(0xFF2E7D32), Color(0xFFC8E6C9), '♡', 2),
  'ENFJ': AvatarTypeConfig(Color(0xFF1B5E20), Color(0xFF0D3B0F), Color(0xFF81C784), '☀', 1),
  'ENFP': AvatarTypeConfig(Color(0xFF66BB6A), Color(0xFF43A047), Color(0xFFE8F5E9), '✿', 2),
  // Sentinels — blue
  'ISTJ': AvatarTypeConfig(Color(0xFF1565C0), Color(0xFF0D47A1), Color(0xFF90CAF9), '⚙', 1),
  'ISFJ': AvatarTypeConfig(Color(0xFF1976D2), Color(0xFF1565C0), Color(0xFFBBDEFB), '♥', 1),
  'ESTJ': AvatarTypeConfig(Color(0xFF0D47A1), Color(0xFF082E6A), Color(0xFF64B5F6), '⚔', 1),
  'ESFJ': AvatarTypeConfig(Color(0xFF42A5F5), Color(0xFF1E88E5), Color(0xFFE3F2FD), '☆', 2),
  // Explorers — orange
  'ISTP': AvatarTypeConfig(Color(0xFFE65100), Color(0xFFBF360C), Color(0xFFFFCC80), '⚒', 3),
  'ISFP': AvatarTypeConfig(Color(0xFFF57C00), Color(0xFFE65100), Color(0xFFFFE0B2), '🎵', 3),
  'ESTP': AvatarTypeConfig(Color(0xFFBF360C), Color(0xFF8E2505), Color(0xFFFF8A65), '⚡', 1),
  'ESFP': AvatarTypeConfig(Color(0xFFFF9800), Color(0xFFF57C00), Color(0xFFFFF3E0), '★', 3),
};
