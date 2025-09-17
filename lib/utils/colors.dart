import 'package:flutter/material.dart';
import 'package:smart_habit_tracker/utils/custom_textStyles.dart';

// Your primary blue color from the design, named 'brand' as in the image
// A dark blue
//const secondary = Color(0xFFFFC107); // An orange accent color

// Color Scheme based on your design
class AppColors {
  static const Color primary = Color(0xFF1D4ED8);
  //   static const Color primary = Color(0xFF6366F1);
  //   static const Color primaryDark = Color(0xFF4F46E5);
  //   static const Color secondary = Color(0xFF64748B);
  //   static const Color background = Color(0xFFFAFAFA);
  //   static const Color surface = Colors.white;
  static const Color error = Color(0xFFEF4444);
  //   static const Color success = Color(0xFF10B981);
  //   static const Color textPrimary = Color(0xFF1E293B);
  //   static const Color textSecondary = Color(0xFF64748B);
  static const Color borderLight = Color(0xFFA0A4AB);
  static const Color borderDark = Color(0XFFF6F6F7);
  static const Color borderFocus = Color(0xFF6888E5);
  static const Color darkBackGroundColor = Color(0XFF242629);
  // Brand/Primary Colors (Blue)
  static const Color brandLight = Color(0xFF42A5F5);
  static const Color brandDefault = Color(0xFF1976D2);
  static const Color brandActive = Color(0xFF1565C0);
  static const Color brandStrong = Color(0xFF0D47A1);
  static const Color brandBold = Color(0xFF001F3F);
<<<<<<< HEAD
=======
  static const Color brandFade = Color(0xFFEBF3FE);
>>>>>>> 2f174197c58c69846eacc078fac82c67b39d42c4

  // Accent Colors (Orange)
  static const Color accentLight = Color(0xFFFFB74D);
  static const Color accentDefault = Color(0xFFFF9800);
  static const Color accentActive = Color(0xFFFB8C00);
  static const Color accentStrong = Color(0xFFF57C00);
  static const Color accentBold = Color(0xFFE65100);

  // Success Colors (Green)
  static const Color successDefault = Color(0xFF4CAF50);
  static const Color successStrong = Color(0xFF388E3C);

  // Warning Colors (Yellow)
  static const Color warningDefault = Color(0xFFFFEB3B);
  static const Color warningStrong = Color(0xFFFBC02D);

  // Error Colors (Red)
  static const Color errorDefault = Color(0xFFF44336);
  static const Color errorStrong = Color(0xFFD32F2F);

  // Info Colors (Light Blue)
  static const Color infoDefault = Color(0xFF2196F3);
  static const Color infoStrong = Color(0xFF1976D2);

  // Base Colors (Gray Scale)
  static const Color light10 = Color(0xFFF5F5F5); // light mode background
  static const Color light20 = Color(0xFFE0E0E0);
  static const Color light40 = Color(0xFFBDBDBD);
  static const Color light60 = Color(0xFF9E9E9E);
  static const Color light80 = Color(0xFF757575);
  static const Color lightFull = Color(0xFF212121);
  static const Color blackTextColor = Color(0xFF000000); // dark mode background
  static const Color dark20 = Color(0xFF262626);
  static const Color dark40 = Color(0xFF424242);
  static const Color dark60 = Color(0xFF616161);
  static const Color dark80 = Color(0xFF757575);
  static const Color whiteTextColor = Color(0xFFFFFFFF);
  static const Color secondaryTextLight = Color(0XFF60646C);
}

final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.primary,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.borderLight,
    // background: AppColors.light10,
    surface: AppColors.whiteTextColor,
    onPrimary: AppColors.whiteTextColor,
    onSecondary: AppColors.blackTextColor,
    // onBackground: AppColors.blackTextColor,
    onSurface: AppColors.secondaryTextLight,
    error: AppColors.error,
<<<<<<< HEAD
  ),
  scaffoldBackgroundColor: AppColors.whiteTextColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.whiteTextColor,
    elevation: 0,
  ),
=======
    onSecondaryContainer: AppColors.brandFade,
  ),
  scaffoldBackgroundColor: AppColors.whiteTextColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.whiteTextColor,
    elevation: 0,
  ),
  bottomAppBarTheme: const BottomAppBarThemeData(
      color: AppColors.whiteTextColor
  ),
>>>>>>> 2f174197c58c69846eacc078fac82c67b39d42c4
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.whiteTextColor,
  ),
  inputDecorationTheme: InputDecorationTheme(
    // filled: true,
    //fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(
        color: Color(0xFFE4E4E4),
        width: 1.0,
      ), // Border subtle
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.borderLight),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.primary), // Brand Light
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.error), // Error default
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.error),
    ),
    labelStyle: const TextStyle(color: Color(0xFF303236)),
  ),
  // Add other widget themes here, like button themes, etc.
  textTheme: appTextTheme.apply(
    bodyColor: AppColors.blackTextColor,
    displayColor: AppColors.blackTextColor,
  ),
  checkboxTheme: CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primary; // Color when checkbox is selected
      }
      return Colors.transparent; // Color when checkbox is not selected
    }),
    checkColor: WidgetStateProperty.all(Colors.white), // Color of the checkmark
    side: WidgetStateBorderSide.resolveWith(
      (states) => BorderSide(
        width: 1,
        color: states.contains(WidgetState.selected)
            ? Colors
                  .transparent // Border color when checkbox is selected
            : Color(0xFFA0A4AB), // Border color when checkbox is not selected
      ),
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4), // Border radius of the checkbox
    ),
  ),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: AppColors.primary,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.borderDark,
    //background: AppColors.blackTextColor,
    surface: AppColors.whiteTextColor,
    onPrimary: AppColors.whiteTextColor,
    onSecondary: AppColors.whiteTextColor,
    //onBackground: AppColors.whiteTextColor,
    onSurface: AppColors.whiteTextColor,
    error: AppColors.errorDefault,
<<<<<<< HEAD
  ),
  scaffoldBackgroundColor: AppColors.darkBackGroundColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.whiteTextColor,
    elevation: 0,
  ),
=======
    onSecondaryContainer: AppColors.brandFade,
  ),
  scaffoldBackgroundColor: AppColors.darkBackGroundColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.darkBackGroundColor,
    elevation: 0,
  ),
  bottomAppBarTheme: const BottomAppBarThemeData(
    color: AppColors.darkBackGroundColor
  ),
>>>>>>> 2f174197c58c69846eacc078fac82c67b39d42c4
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.whiteTextColor,
  ),

  inputDecorationTheme: InputDecorationTheme(
    // filled: true,
    // fillColor: const Color(0xFF131313),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(
        color: AppColors.borderDark,
      ), // Border default
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.borderDark),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.borderFocus),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFFF44B4B)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFFF44B4B)),
    ),
    labelStyle: const TextStyle(color: Color(0xFF888888)),
  ),
  // Add other dark mode-specific widget themes
  textTheme: appTextTheme.apply(
    bodyColor: AppColors.whiteTextColor,
    displayColor: AppColors.whiteTextColor,
  ),

  checkboxTheme: CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primary; // Color when checkbox is selected
      }
      return Colors.transparent; // Color when checkbox is not selected
    }),
    checkColor: WidgetStateProperty.all(Colors.white), // Color of the checkmark
    side: WidgetStateBorderSide.resolveWith(
      (states) => BorderSide(
        width: 1,
        color: states.contains(WidgetState.selected)
            ? Colors
                  .transparent // Border color when checkbox is selected
            : Color(0xFFA0A4AB), // Border color when checkbox is not selected
      ),
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4), // Border radius of the checkbox
    ),
  ),
);

// const primary = Colors.blueAccent;
// const secondary = Colors.lightGreen;

// // Color Scheme
// class AppColors {
//   static const Color primary = Color(0xFF6366F1);
//   static const Color primaryDark = Color(0xFF4F46E5);
//   static const Color secondary = Color(0xFF64748B);
//   static const Color background = Color(0xFFFAFAFA);
//   static const Color surface = Colors.white;
//   static const Color error = Color(0xFFEF4444);
//   static const Color success = Color(0xFF10B981);
//   static const Color textPrimary = Color(0xFF1E293B);
//   static const Color textSecondary = Color(0xFF64748B);
//   static const Color border = Color(0xFFE2E8F0);
//   static const Color borderFocus = Color(0xFF6366F1);
// }

// final lightTheme = ThemeData(
//   brightness: Brightness.light,
//   primaryColor: primary,
//   colorScheme: ColorScheme.light(
//     primary: primary,
//     secondary: secondary,
//     surface: Colors.white,
//     onPrimary: Colors.white,
//     onSecondary: Colors.black,
//     onSurface: Colors.black,
//   ),
//   scaffoldBackgroundColor: Colors.grey[100],
//   appBarTheme: AppBarTheme(
//     backgroundColor: primary,
//     foregroundColor: Colors.white,
//     elevation: 0,
//   ),
//   floatingActionButtonTheme: FloatingActionButtonThemeData(
//     backgroundColor: secondary,
//     foregroundColor: Colors.black,
//   ),
//   textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.black87)),
// );

// final darkTheme = ThemeData(
//   brightness: Brightness.dark,
//   primaryColor: primary,
//   colorScheme: ColorScheme.dark(
//     primary: primary,
//     secondary: secondary,
//     surface: Colors.grey[800]!,
//     onPrimary: Colors.white,
//     onSecondary: Colors.black,
//     onSurface: Colors.white,
//   ),
//   scaffoldBackgroundColor: Colors.black,
//   appBarTheme: AppBarTheme(
//     backgroundColor: primary,
//     foregroundColor: Colors.white,
//     elevation: 0,
//   ),
//   floatingActionButtonTheme: FloatingActionButtonThemeData(
//     backgroundColor: secondary,
//     foregroundColor: Colors.black,
//   ),
//   textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.white)),
// );
