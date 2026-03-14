import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../themes/app_colors.dart';

enum AppThemeMode { light, dark, system }

class ThemeController extends GetxController {
  final Rxn<AppThemeMode> themeMode = Rxn<AppThemeMode>(AppThemeMode.dark);
  final RxBool isDarkMode = true.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeTheme();
  }

  void _initializeTheme() {
    // Default to dark theme
    setThemeMode(AppThemeMode.dark);
  }

  void setThemeMode(AppThemeMode mode) {
    themeMode.value = mode;
    _updateAppColors(mode);
    update();
  }

  void toggleTheme() {
    final current = themeMode.value ?? AppThemeMode.dark;
    if (current == AppThemeMode.dark) {
      setThemeMode(AppThemeMode.light);
    } else if (current == AppThemeMode.light) {
      setThemeMode(AppThemeMode.system);
    } else {
      setThemeMode(AppThemeMode.dark);
    }
  }

  void _updateAppColors(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.dark:
        AppColors.isDark = true;
        isDarkMode.value = true;
        break;
      case AppThemeMode.light:
        AppColors.isDark = false;
        isDarkMode.value = false;
        break;
      case AppThemeMode.system:
        // System theme will be handled by GetMaterialApp
        isDarkMode.value = MediaQuery.of(Get.context!).platformBrightness == Brightness.dark;
        AppColors.isDark = isDarkMode.value;
        break;
    }
  }

  String getThemeLabel() {
    switch (themeMode.value) {
      case AppThemeMode.dark:
        return 'Dark';
      case AppThemeMode.light:
        return 'Light';
      case AppThemeMode.system:
        return 'System';
      default:
        return 'Dark';
    }
  }

  IconData getThemeIcon() {
    switch (themeMode.value) {
      case AppThemeMode.dark:
        return Icons.dark_mode;
      case AppThemeMode.light:
        return Icons.light_mode;
      case AppThemeMode.system:
        return Icons.phone_android;
      default:
        return Icons.dark_mode;
    }
  }
}
