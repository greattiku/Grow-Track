// lib/controllers/theme_controller.dart

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _box = GetStorage(); // Create a GetStorage instance
  final _key = 'isDarkMode'; // A key for the stored value
  // RxBool to track state in UI
  var isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Load saved theme at startup
    final savedTheme = _box.read(_key);
    if (savedTheme != null) {
      isDarkMode.value = savedTheme;
      Get.changeThemeMode(savedTheme ? ThemeMode.dark : ThemeMode.light);
    }
  }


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
  // void toggleTheme() {
  //   final currentThemeIsDark = Get.isDarkMode;
  //   final newThemeMode = currentThemeIsDark ? ThemeMode.light : ThemeMode.dark;
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    final newThemeMode = isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

    // Change the theme mode
    Get.changeThemeMode(newThemeMode);

    // Save the new preference to local storage
    _box.write(_key, !isDarkMode.value);
  }
var isPushNotification = false.obs;
  void toggleNotification(){
    isPushNotification.value = !isPushNotification.value;
  }


  var isEmailNotification = false.obs;
  void toggleEmailNotification(){
    isEmailNotification.value = !isEmailNotification.value;
  }
}
