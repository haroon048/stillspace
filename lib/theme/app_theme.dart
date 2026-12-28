import 'package:flutter/material.dart';

import 'app_colors.dart';

/// App-wide theme: DM Serif Display headings, DM Sans body.
class AppTheme {
  AppTheme._();

  static const String headingFont = 'DMSerifDisplay';
  static const String bodyFont = 'DMSans';

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.forest,
        primary: AppColors.forest,
        surface: AppColors.cream,
      ),
      fontFamily: bodyFont,
    );
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displayLarge: _heading(56),
        displayMedium: _heading(44),
        headlineLarge: _heading(36),
        headlineMedium: _heading(28),
        headlineSmall: _heading(22),
        titleLarge: _heading(20),
        bodyLarge: const TextStyle(
          fontFamily: bodyFont,
          fontSize: 17,
          height: 1.55,
          color: AppColors.textDark,
        ),
        bodyMedium: const TextStyle(
          fontFamily: bodyFont,
          fontSize: 15,
          height: 1.55,
          color: AppColors.textDark,
        ),
        bodySmall: const TextStyle(
          fontFamily: bodyFont,
          fontSize: 13,
          height: 1.45,
          color: AppColors.textMuted,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        hintStyle: const TextStyle(color: AppColors.textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.forest, width: 1.6),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.white,
        selectedColor: AppColors.forest,
        labelStyle: const TextStyle(fontFamily: bodyFont, fontSize: 14),
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: AppColors.forest,
        thumbColor: AppColors.forest,
        inactiveTrackColor: AppColors.sage,
      ),
    );
  }

  static TextStyle _heading(double size) {
    return TextStyle(
      fontFamily: headingFont,
      fontSize: size,
      height: 1.15,
      color: AppColors.deepGreen,
      fontWeight: FontWeight.w400,
    );
  }

  /// Serif heading style with a custom size / colour.
  static TextStyle heading(double size, {Color? color}) {
    return TextStyle(
      fontFamily: headingFont,
      fontSize: size,
      height: 1.15,
      color: color ?? AppColors.deepGreen,
    );
  }
}
