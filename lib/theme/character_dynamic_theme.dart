import 'package:flutter/material.dart';

import '../models/character.dart';

class CharacterDynamicTheme {
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color headingColor;
  final Color bodyColor;
  final Color cardColor;
  final Color cardBorder;
  final Color fabBackground;
  final Color fabForeground;
  final Color glassTint;
  final Color bottomBar;
  final List<Color> backgroundGradient;

  const CharacterDynamicTheme({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.headingColor,
    required this.bodyColor,
    required this.cardColor,
    required this.cardBorder,
    required this.fabBackground,
    required this.fabForeground,
    required this.glassTint,
    required this.bottomBar,
    required this.backgroundGradient,
  });
}

class CharacterThemeResolver {
  static const CharacterDynamicTheme _m78Theme = CharacterDynamicTheme(
    primary: Color(0xFFC9D1DC),
    secondary: Color(0xFFD93A3A),
    accent: Color(0x802C9CFF),
    headingColor: Colors.white,
    bodyColor: Color(0xFFEAF0F8),
    cardColor: Color(0xCC101823),
    cardBorder: Color(0xFF5A6A82),
    fabBackground: Color(0xFFD93A3A),
    fabForeground: Colors.white,
    glassTint: Color(0xAA101A28),
    bottomBar: Color(0xE6111C2A),
    backgroundGradient: [
      Color(0xFF0E141F),
      Color(0xFF2E394A),
      Color(0xFF4B1111),
    ],
  );

  static const CharacterDynamicTheme _shuTheme = CharacterDynamicTheme(
    primary: Color(0xFF2EA85A),
    secondary: Color(0xFF1A4E2F),
    accent: Color(0xFFA9F5BC),
    headingColor: Colors.white,
    bodyColor: Color(0xFFEAF7EE),
    cardColor: Color(0xCC12271A),
    cardBorder: Color(0xFF3C8456),
    fabBackground: Color(0xFF2EA85A),
    fabForeground: Colors.white,
    glassTint: Color(0xAA173121),
    bottomBar: Color(0xE0122A1B),
    backgroundGradient: [
      Color(0xFF08120B),
      Color(0xFF163A24),
      Color(0xFF2A6A43),
    ],
  );

  static const CharacterDynamicTheme _weiTheme = CharacterDynamicTheme(
    primary: Color(0xFF2F6CE8),
    secondary: Color(0xFF163D8D),
    accent: Color(0xFF9AB8FF),
    headingColor: Colors.white,
    bodyColor: Color(0xFFEAF1FF),
    cardColor: Color(0xCC111A33),
    cardBorder: Color(0xFF3B5EBA),
    fabBackground: Color(0xFF2F6CE8),
    fabForeground: Colors.white,
    glassTint: Color(0xAA172442),
    bottomBar: Color(0xE00D1A38),
    backgroundGradient: [
      Color(0xFF070E1F),
      Color(0xFF1A3573),
      Color(0xFF305BB8),
    ],
  );

  static const CharacterDynamicTheme _wuTheme = CharacterDynamicTheme(
    primary: Color(0xFFE25050),
    secondary: Color(0xFF8C2020),
    accent: Color(0xFFFFB3B3),
    headingColor: Colors.white,
    bodyColor: Color(0xFFFFEEEE),
    cardColor: Color(0xCC2D0F0F),
    cardBorder: Color(0xFFB04747),
    fabBackground: Color(0xFFE25050),
    fabForeground: Colors.white,
    glassTint: Color(0xAA3A1717),
    bottomBar: Color(0xE0260E0E),
    backgroundGradient: [
      Color(0xFF1A0909),
      Color(0xFF6E2020),
      Color(0xFF9F3434),
    ],
  );

  static const CharacterDynamicTheme _othersTheme = CharacterDynamicTheme(
    primary: Color(0xFF8A64C2),
    secondary: Color(0xFF4E3373),
    accent: Color(0xFFCBB2F1),
    headingColor: Colors.white,
    bodyColor: Color(0xFFF3EEFF),
    cardColor: Color(0xCC1E152A),
    cardBorder: Color(0xFF73559D),
    fabBackground: Color(0xFF8A64C2),
    fabForeground: Colors.white,
    glassTint: Color(0xAA2D1E42),
    bottomBar: Color(0xE01F1430),
    backgroundGradient: [
      Color(0xFF130D1D),
      Color(0xFF37214F),
      Color(0xFF5E3B84),
    ],
  );

  static CharacterDynamicTheme resolve(Character character) {
    if (_isM78Signature(character)) {
      return _m78Theme;
    }

    switch (character.faction) {
      case Faction.shu:
        return _shuTheme;
      case Faction.wei:
        return _weiTheme;
      case Faction.wu:
        return _wuTheme;
      case Faction.others:
        return _othersTheme;
    }
  }

  static bool _isM78Signature(Character character) {
    final probe =
        '${character.name} ${character.model} ${character.description}'
            .toLowerCase();
    return probe.contains('m78') || probe.contains('ultra');
  }
}
