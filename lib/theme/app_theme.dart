// lib/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Core palette
  static const Color background = Color(0xFFF4F6FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceCard = Color(0xFFEAF0F8);
  static const Color gold = Color(0xFF92702A);
  static const Color goldDim = Color(0xFFC1A46A);
  static const Color textPrimary = Color(0xFF1D2330);
  static const Color textSecondary = Color(0xFF5E6676);
  static const Color divider = Color(0xFFC9D2DE);

  // Faction accents
  static const Color shu = Color(0xFF2E9E53);
  static const Color shuDark = Color(0xFF1F6E3A);
  static const Color wei = Color(0xFF2D63D8);
  static const Color weiDark = Color(0xFF1E4299);
  static const Color wu = Color(0xFFD34848);
  static const Color wuDark = Color(0xFF972D2D);
  static const Color others = Color(0xFF7D57B2);
  static const Color othersDark = Color(0xFF563B7A);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.gold,
        secondary: AppColors.wei,
        surface: AppColors.surface,
        onPrimary: AppColors.textPrimary,
        onSurface: AppColors.textPrimary,
      ),
      textTheme:
          GoogleFonts.cinzelTextTheme(ThemeData.light().textTheme).copyWith(
        displayLarge: GoogleFonts.cinzel(
          fontSize: 42,
          fontWeight: FontWeight.w700,
          color: AppColors.gold,
          letterSpacing: 2.0,
        ),
        displayMedium: GoogleFonts.cinzel(
          fontSize: 31,
          fontWeight: FontWeight.w600,
          color: AppColors.gold,
          letterSpacing: 1.5,
        ),
        headlineLarge: GoogleFonts.cinzel(
          fontSize: 29,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          letterSpacing: 1.2,
        ),
        headlineMedium: GoogleFonts.cinzel(
          fontSize: 23,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
          letterSpacing: 1.0,
        ),
        titleLarge: GoogleFonts.crimsonPro(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleMedium: GoogleFonts.crimsonPro(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
        bodyLarge: GoogleFonts.crimsonPro(
          fontSize: 21,
          color: AppColors.textPrimary,
          height: 1.7,
        ),
        bodyMedium: GoogleFonts.crimsonPro(
          fontSize: 18,
          color: AppColors.textSecondary,
          height: 1.6,
        ),
        labelSmall: GoogleFonts.cinzel(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
          color: AppColors.gold,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.gold,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.cinzel(
          fontSize: 23,
          fontWeight: FontWeight.w600,
          color: AppColors.gold,
          letterSpacing: 1.5,
        ),
        iconTheme: const IconThemeData(color: AppColors.gold),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.gold,
        unselectedLabelColor: AppColors.textSecondary,
        indicatorColor: AppColors.gold,
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle: GoogleFonts.cinzel(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.0,
        ),
        unselectedLabelStyle: GoogleFonts.cinzel(
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceCard,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.divider, width: 1),
        ),
      ),
    );
  }

  static Color factionColor(String faction) {
    switch (faction.toLowerCase()) {
      case 'shu':
        return AppColors.shu;
      case 'wei':
        return AppColors.wei;
      case 'wu':
        return AppColors.wu;
      default:
        return AppColors.others;
    }
  }

  static Color factionColorDark(String faction) {
    switch (faction.toLowerCase()) {
      case 'shu':
        return AppColors.shuDark;
      case 'wei':
        return AppColors.weiDark;
      case 'wu':
        return AppColors.wuDark;
      default:
        return AppColors.othersDark;
    }
  }
}
