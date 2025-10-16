import 'package:flutter/material.dart';
import 'package:smart_habit_tracker/utils/custom_textstyles.dart';

// Your primary blue color from the design, named 'brand' as in the image
// A dark blue
//const secondary = Color(0xFFFFC107); // An orange accent color

// Color Scheme based on your design
class AppColors {
  static const Color primary = Color(0xFF1D4ED8);
  static const Color error = Color(0xFFEF4444);
  static const Color borderLight = Color(0xFFA0A4AB);
  static const Color borderDark = Color(0XFFF6F6F7);
  static const Color borderFocus = Color(0xFF6888E5);
  static const Color darkBackGroundColor = Color(0XFF242629);
  static const Color brandFade = Color(0xFFEBF3FE);

  static const Color errorDefault = Color(0xFFF44336);

  static const Color lightFull = Color(0xFF212121);
  static const Color blackTextColor = Color(0xFF000000); 
  static const Color whiteTextColor = Color(0xFFFFFFFF);
  static const Color secondaryTextLight = Color(0XFF60646C);
  static const Color disabledOnLightSurface = Color(0XFFCCCCCC);
  static const Color secondryTextDark = Color(0XFF6888E5);
  static const Color darkSurfce = Color(0XFF303236);
  static const Color lightSurface = Color(0XFFCCCCCC);
   
}

final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.primary,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.borderLight,
    surfaceContainer: AppColors.lightSurface,
    surface: Color(0XFFEBF3FE),
    onPrimary: AppColors.whiteTextColor,
    onSecondary: AppColors.blackTextColor,
    // onBackground: AppColors.blackTextColor,
    onSurface: AppColors.secondaryTextLight,
    error: AppColors.error,
    //primaryContainer: Color(0XFFEBF3FE),
    onSecondaryContainer: AppColors.brandFade,
  ),
  primaryColorDark: AppColors.primary,
  scaffoldBackgroundColor: AppColors.whiteTextColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.whiteTextColor,
    elevation: 0,
  ),
  bottomAppBarTheme: const BottomAppBarTheme(
      color: AppColors.whiteTextColor
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.whiteTextColor,
  ),
  iconButtonTheme: IconButtonThemeData(
    style: ButtonStyle(

    )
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
  

  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primary; // Thumb color when ON
      }
      return AppColors.lightSurface; // Thumb color when OFF
    }),
    trackColor: WidgetStateProperty.resolveWith<Color>((states) {
          Color applyOpacity(Color color, double opacity) {
  assert(opacity >= 0 && opacity <= 1);
  // convert to 0-255 alpha to avoid precision loss
  return color.withAlpha((opacity * 255).round());
}
      if (states.contains(WidgetState.selected)) {
        return applyOpacity(AppColors.primary,0.5);  // Track color when ON
      }
      return AppColors.borderLight; // Track color when OFF
    }),
    trackOutlineColor: WidgetStateProperty.all(Colors.transparent), // Removes the border
    trackOutlineWidth: WidgetStateProperty.all(0), // Sets the border width to 0
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, // Reduces the overall size
  ),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: AppColors.primary,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.borderDark,
    surfaceContainer: AppColors.darkSurfce,
    surface: AppColors.darkSurfce,
    onPrimary: AppColors.whiteTextColor,
    onSecondary: AppColors.whiteTextColor,
    //onBackground: AppColors.whiteTextColor,
    onSurface: AppColors.whiteTextColor,
    error: AppColors.errorDefault,
    primaryContainer: AppColors.darkSurfce,
    onSecondaryContainer: AppColors.brandFade,
  ),
  primaryColorDark: AppColors.secondryTextDark,
  scaffoldBackgroundColor: AppColors.darkBackGroundColor,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.darkBackGroundColor,
    elevation: 0,
  ),
  bottomAppBarTheme: const BottomAppBarTheme(
    color: AppColors.darkBackGroundColor
  ),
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



  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.secondryTextDark; // Thumb color when ON
      }
      return AppColors.darkSurfce; // Thumb color when OFF
    }),
    trackColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.secondryTextDark; // Track color when ON
      }
      return AppColors.borderDark; // Track color when OFF
    }),
    trackOutlineColor: WidgetStateProperty.all(Colors.transparent), // Removes the border
    trackOutlineWidth: WidgetStateProperty.all(0), // Sets the border width to 0
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, // Reduces the overall size
  ),

);
