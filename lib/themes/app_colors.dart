import 'package:flutter/material.dart';

/// Light Theme Colors
class AppColorsLight {
  // Backgrounds
  static const Color scaffoldBackground = Color(0xFFF8F9FA);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color appBarBackground = Color(0xFFFAFAFA);

  // Text Colors
  static const Color primaryText = Color(0xFF1F1F1F);
  static const Color secondaryText = Color(0xFF6C757D);
  static const Color hintText = Color(0xFFADB5BD);

  // Accent Colors
  static const Color primaryAccent = Color(0xFF0066FF);
  static const Color accentBlue = Color(0xFF0099FF);
  static const Color accentLight = Color(0xFFE7F1FF);

  // Borders
  static const Color borderColor = Color(0xFFE9ECEF);

  // Glass Effect
  static const Color glassDark = Color(0xFF1F1F1F);
  
  // Status Colors
  static const Color successColor = Color(0xFF28A745);
  static const Color errorColor = Color(0xFFDC3545);
  static const Color warningColor = Color(0xFFFFC107);

  // Shimmer
  static const Color shimmerBase = Color(0xFFE9ECEF);
  static const Color shimmerHighlight = Color(0xFFF5F7F8);
}

/// Dark Theme Colors
class AppColorsDark {
  // Backgrounds
  static const Color scaffoldBackground = Color(0xFF0A0A0A);
  static const Color cardBackground = Color(0xFF1A1A1A);
  static const Color appBarBackground = Color(0xFF0F0F0F);

  // Text Colors
  static const Color primaryText = Color(0xFFFAFAFA);
  static const Color secondaryText = Color(0xFFB0B0B0);
  static const Color hintText = Color(0xFF707070);

  // Accent Colors
  static const Color primaryAccent = Color(0xFF1E90FF);
  static const Color accentBlue = Color(0xFF0099FF);
  static const Color accentLight = Color(0xFF1A3A52);

  // Borders
  static const Color borderColor = Color(0xFF2A2A2A);

  // Glass Effect
  static const Color glassLight = Color(0xFFFFFFFF);

  // Status Colors
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFFF5252);
  static const Color warningColor = Color(0xFFFDD835);

  // Shimmer
  static const Color shimmerBase = Color(0xFF2A2A2A);
  static const Color shimmerHighlight = Color(0xFF383838);
}

/// Unified Theme Colors - Access based on brightness
class AppColors {
  static bool isDark = true; // Default to dark

  static Color get scaffoldBackground =>
      isDark ? AppColorsDark.scaffoldBackground : AppColorsLight.scaffoldBackground;

  static Color get cardBackground =>
      isDark ? AppColorsDark.cardBackground : AppColorsLight.cardBackground;

  static Color get appBarBackground =>
      isDark ? AppColorsDark.appBarBackground : AppColorsLight.appBarBackground;

  static Color get primaryText =>
      isDark ? AppColorsDark.primaryText : AppColorsLight.primaryText;

  static Color get secondaryText =>
      isDark ? AppColorsDark.secondaryText : AppColorsLight.secondaryText;

  static Color get hintText =>
      isDark ? AppColorsDark.hintText : AppColorsLight.hintText;

  static Color get primaryAccent =>
      isDark ? AppColorsDark.primaryAccent : AppColorsLight.primaryAccent;

  static Color get accentBlue =>
      isDark ? AppColorsDark.accentBlue : AppColorsLight.accentBlue;

  static Color get accentLight =>
      isDark ? AppColorsDark.accentLight : AppColorsLight.accentLight;

  static Color get borderColor =>
      isDark ? AppColorsDark.borderColor : AppColorsLight.borderColor;

  static Color get glassOverlay =>
      isDark ? AppColorsDark.glassLight : AppColorsLight.glassDark;

  static Color get successColor =>
      isDark ? AppColorsDark.successColor : AppColorsLight.successColor;

  static Color get errorColor =>
      isDark ? AppColorsDark.errorColor : AppColorsLight.errorColor;

  static Color get shimmerBase =>
      isDark ? AppColorsDark.shimmerBase : AppColorsLight.shimmerBase;

  static Color get shimmerHighlight =>
      isDark ? AppColorsDark.shimmerHighlight : AppColorsLight.shimmerHighlight;
}
