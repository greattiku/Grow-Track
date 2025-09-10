// lib/controllers/theme_controller.dart

import 'package:get/get.dart';
import 'package:flutter/material.dart';

// lib/controllers/theme_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _box = GetStorage(); // Create a GetStorage instance
  final _key = 'isDarkMode'; // A key for the stored value

  // Get the stored theme mode
  ThemeMode get themeMode {
    final bool? isDark = _box.read(_key);
    // If the value exists, return the corresponding ThemeMode; otherwise,
    // default to the system's theme mode.
    if (isDark != null) {
      return isDark ? ThemeMode.dark : ThemeMode.light;
    }
    return ThemeMode.system;
  }

  // Toggle between themes and save the preference
  void toggleTheme() {
    final currentThemeIsDark = Get.isDarkMode;
    final newThemeMode = currentThemeIsDark ? ThemeMode.light : ThemeMode.dark;

    // Change the theme mode
    Get.changeThemeMode(newThemeMode);

    // Save the new preference to local storage
    _box.write(_key, !currentThemeIsDark);
  }
}
