import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppThemeConfig {
  // Theme Mode
  static const String themeModeKey = 'theme_mode';
  static const String darkModeValue = 'dark';
  static const String lightModeValue = 'light';
  static const String systemModeValue = 'system';

  /// Get Light Theme
  static ThemeData getLightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColorsLight.scaffoldBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColorsLight.appBarBackground,
        foregroundColor: AppColorsLight.primaryText,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColorsLight.primaryText),
      ),
      cardTheme: CardThemeData(
        color: AppColorsLight.cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(
            color: AppColorsLight.borderColor,
            width: 1.5,
          ),
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: AppColorsLight.primaryText,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: TextStyle(
          color: AppColorsLight.primaryText,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: AppColorsLight.primaryText,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppColorsLight.secondaryText,
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: AppColorsLight.hintText,
          fontSize: 12,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColorsLight.scaffoldBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(
            color: AppColorsLight.borderColor,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(
            color: AppColorsLight.borderColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(
            color: AppColorsLight.primaryAccent,
            width: 2,
          ),
        ),
        hintStyle: const TextStyle(color: AppColorsLight.hintText),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorsLight.primaryAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColorsLight.primaryAccent,
      ),
      colorScheme: const ColorScheme.light(
        primary: AppColorsLight.primaryAccent,
        secondary: AppColorsLight.accentLight,
        surface: AppColorsLight.cardBackground,
      ),
    );
  }

  /// Get Dark Theme
  static ThemeData getDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColorsDark.scaffoldBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColorsDark.appBarBackground,
        foregroundColor: AppColorsDark.primaryText,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColorsDark.primaryText),
      ),
      cardTheme: CardThemeData(
        color: AppColorsDark.cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(
            color: AppColorsDark.borderColor,
            width: 1.5,
          ),
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: AppColorsDark.primaryText,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: TextStyle(
          color: AppColorsDark.primaryText,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: AppColorsDark.primaryText,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppColorsDark.secondaryText,
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: AppColorsDark.hintText,
          fontSize: 12,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColorsDark.cardBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(
            color: AppColorsDark.borderColor,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(
            color: AppColorsDark.borderColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(
            color: AppColorsDark.primaryAccent,
            width: 2,
          ),
        ),
        hintStyle: const TextStyle(color: AppColorsDark.hintText),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorsDark.primaryAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColorsDark.primaryAccent,
      ),
      colorScheme: const ColorScheme.dark(
        primary: AppColorsDark.primaryAccent,
        secondary: AppColorsDark.accentLight,
        surface: AppColorsDark.cardBackground,
      ),
    );
  }
}
