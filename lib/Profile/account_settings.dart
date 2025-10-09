import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/controllers/theme_controller.dart';
import 'package:smart_habit_tracker/utils/colors.dart';

class AccountSettings extends StatelessWidget {
  const AccountSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSecondary),
        ),
        centerTitle: true,
        title: Text(
          'Settings',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Appearance',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: theme.colorScheme.onSecondary,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Dark Mode',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: theme.colorScheme.onSecondary,
                  ),
                ),
                Obx(() {
                  final themeController = Get.find<ThemeController>();
                  final isDarkMode = themeController.isDarkMode.value;

                  // Determine the colors based on the current theme
                  Color activeThumbColor = theme.primaryColorDark;
                  Color activeTrackColor = theme
                      .scaffoldBackgroundColor; // A lighter shade of blue for the track
                  Color inactiveThumbColor = isDarkMode
                      ? AppColors.darkSurfce
                      : AppColors.lightSurface;
                  Color inactiveTrackColor = isDarkMode
                      ? theme.scaffoldBackgroundColor
                      : AppColors.whiteTextColor;

                  return Transform.scale(
                    scale: 0.8, // < 1.0 = smaller, > 1.0 = bigger
                    child: Switch(
                      value: isDarkMode,
                      onChanged: (val) => themeController.toggleTheme(),
                      activeColor:
                          activeThumbColor, // This sets the thumb color when the switch is ON
                      activeTrackColor:
                          activeTrackColor, // This sets the track color when the switch is ON
                      inactiveThumbColor:
                          inactiveThumbColor, // Thumb color when OFF
                      inactiveTrackColor:
                          inactiveTrackColor, // Track color when OFF
                      trackOutlineColor: WidgetStateProperty.all(
                        theme.primaryColorDark,
                      ), // Removes the border
                      trackOutlineWidth: WidgetStateProperty.all(0.5),
                    ),
                  );
                }),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'Notification',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: theme.colorScheme.onSecondary,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Push Notification',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: theme.colorScheme.onSecondary,
                  ),
                ),
                Obx(() {
                  final themeController = Get.find<ThemeController>();
                  final isDarkMode = themeController.isDarkMode.value;
                  final isPushNotification =
                      themeController.isPushNotification.value;
                  // Determine the colors based on the current theme
                  Color activeThumbColor = theme.primaryColorDark;
                  Color activeTrackColor = theme
                      .scaffoldBackgroundColor; // A lighter shade of blue for the track
                  Color inactiveThumbColor = isDarkMode
                      ? AppColors.whiteTextColor
                      : AppColors.borderLight;
                  Color inactiveTrackColor = isDarkMode
                      ? theme.scaffoldBackgroundColor
                      : AppColors.whiteTextColor;

                  return Transform.scale(
                    scale: 0.8, // < 1.0 = smaller, > 1.0 = bigger
                    child: Switch(
                      value: isPushNotification,
                      onChanged: (val) => {
                        themeController.toggleNotification(),
                      },
                      activeColor:
                          activeThumbColor, // This sets the thumb color when the switch is ON
                      activeTrackColor:
                          activeTrackColor, // This sets the track color when the switch is ON
                      inactiveThumbColor:
                          inactiveThumbColor, // Thumb color when OFF
                      inactiveTrackColor:
                          inactiveTrackColor, // Track color when OFF
                      trackOutlineColor: WidgetStateProperty.all(
                        theme.primaryColorDark,
                      ), // Removes the border
                      trackOutlineWidth: WidgetStateProperty.all(0.5),
                    ),
                  );
                }),
              ],
            ),

            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Email Notification',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: theme.colorScheme.onSecondary,
                  ),
                ),
                Obx(() {
                  final themeController = Get.find<ThemeController>();
                  final isDarkMode = themeController.isDarkMode.value;
                  final isEmailNotification =
                      themeController.isEmailNotification.value;
                  // Determine the colors based on the current theme
                  Color activeThumbColor = theme.primaryColorDark;
                  Color activeTrackColor = theme
                      .scaffoldBackgroundColor; // A lighter shade of blue for the track
                  Color inactiveThumbColor = isDarkMode
                      ? AppColors.whiteTextColor
                      : AppColors.borderLight;
                  Color inactiveTrackColor = isDarkMode
                      ? theme.scaffoldBackgroundColor
                      : AppColors.whiteTextColor;

                  return Transform.scale(
                    scale: 0.8, // < 1.0 = smaller, > 1.0 = bigger
                    child: Switch(
                      value: isEmailNotification,
                      onChanged: (val) => {
                        themeController.toggleEmailNotification(),
                      },
                      activeColor:
                          activeThumbColor, // This sets the thumb color when the switch is ON
                      activeTrackColor:
                          activeTrackColor, // This sets the track color when the switch is ON
                      inactiveThumbColor:
                          inactiveThumbColor, // Thumb color when OFF
                      inactiveTrackColor:
                          inactiveTrackColor, // Track color when OFF
                      trackOutlineColor: WidgetStateProperty.all(
                        theme.primaryColorDark,
                      ), // Removes the border
                      trackOutlineWidth: WidgetStateProperty.all(0.5),
                    ),
                  );
                }),
              ],
            ),

            SizedBox(height: 20),

            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () {},
              child: Text(
                'Dectivate Account',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: theme.colorScheme.onSecondary,
                ),
              ),
            ),
            SizedBox(height: 10),

            Text(
              'Temporariy deactivate your account. Easily Reactivate when you’re ready',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: theme.colorScheme.onSecondary,
              ),
            ),

SizedBox(height: 20),
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () {},
              child: Text(
                'Delete Account',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: Colors.red,
                ),
              ),
            ),
            SizedBox(height: 10),

            Text(
              'Permanently delete your account and data. Proceed with caution.',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: theme.colorScheme.onSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
