import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:drov/data/local/shared_preference_service.dart';
import 'package:drov/data/local/preference_keys.dart';

class ThemeController extends GetxController {
  final Rx<ThemeMode> themeMode = ThemeMode.dark.obs;

  @override
  void onInit() {
    super.onInit();
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    await SharedPreferenceService().ensureInitialized();
    final isDarkMode = SharedPreferenceService.getBool(
      PreferenceKeys.IS_DARK_MODE,
      defaultValue: true,
    ) ?? true;
    themeMode.value = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    Get.changeThemeMode(themeMode.value);
    updateSystemUI();
  }

  Future<void> toggleTheme() async {
    await SharedPreferenceService().ensureInitialized();
    final newMode = themeMode.value == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    themeMode.value = newMode;
    SharedPreferenceService.setBool(
      PreferenceKeys.IS_DARK_MODE,
      newMode == ThemeMode.dark,
    );
    Get.changeThemeMode(newMode);
    updateSystemUI();
    update(); // Update GetBuilder
  }

  void updateSystemUI() {
    final isDark = themeMode.value == ThemeMode.dark;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: isDark ? const Color(0xFF171718) : Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: isDark ? const Color(0xFF171718) : Colors.white,
        systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
    );
  }

  bool get isDarkMode => themeMode.value == ThemeMode.dark;
}

