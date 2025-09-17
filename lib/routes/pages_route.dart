// lib/routes/pages.dart

import 'package:get/get.dart';
import 'package:smart_habit_tracker/%20bindings.dart';
import 'package:smart_habit_tracker/Authentication/forgot_password.dart';
import 'package:smart_habit_tracker/Authentication/otp.dart';
import 'package:smart_habit_tracker/Authentication/reset_successpage.dart';
import 'package:smart_habit_tracker/Authentication/screens/sign_in_screen.dart';
import 'package:smart_habit_tracker/Authentication/screens/sign_up_screen.dart';
import 'package:smart_habit_tracker/Authentication/secure_accontPage.dart';
<<<<<<< HEAD
=======
import 'package:smart_habit_tracker/Habits/user_interface/habit_form.dart';
>>>>>>> 2f174197c58c69846eacc078fac82c67b39d42c4
import 'package:smart_habit_tracker/Onboarding/onboarding_screen.dart';
import 'package:smart_habit_tracker/Onboarding/splash_screen.dart';
import 'package:smart_habit_tracker/Widgets/loading_animation.dart';

<<<<<<< HEAD
import '../Habits/pages.dart';
=======
import '../Habits/user_interface/pages.dart';
>>>>>>> 2f174197c58c69846eacc078fac82c67b39d42c4

// lib/routes/routes.dart

abstract class Routes {
  static const splashScreen = '/splashScreen';
  static const onboarding = '/onboarding';
  static const home = '/home';
<<<<<<< HEAD
=======
  static const habitForm = '/habitForm';
>>>>>>> 2f174197c58c69846eacc078fac82c67b39d42c4
  static const pages = '/pages';
  static const signUp = '/signup';
  static const signIn = '/signin';
  static const forgotPassword = '/forgotPassword';
  static const otp = '/otp';
  static const secureAccount = '/secureAccount';
  static const resetSuccess = '/resetSuccess';
  static const profile = '/profile';
  static const cardStreak = '/cardStreak'; // Example of adding more routes
  static const loader = '/loader';
}

class AppPages {
  static final routes = <GetPage>[
    GetPage(
      name: '/',
      page: () => SplashScreen(),
      // binding: AppBindings(), // Bindings are defined per route
    ),
    GetPage(
      name: Routes.onboarding,
      page: () => OnboardingScreen(),
      binding: AppBindings(), // Bindings are defined per route
    ),
<<<<<<< HEAD
=======
    GetPage(
      name: Routes.habitForm,
      page: () => HabitForm.fromRoute(), // Use the .fromRoute() constructor so that we can edit form page
      binding: AppBindings(), // Bindings are defined per route
    ),
>>>>>>> 2f174197c58c69846eacc078fac82c67b39d42c4
    // GetPage(
    //   name: Routes.home,
    //   page: () => homePage(),
    //   binding: AppBindings(), // Bindings are defined per route
    // ),
    GetPage(
      name: Routes.signUp,
      page: () => SignUpScreen(),
      binding: AppBindings(),
    ),
    GetPage(
      name: Routes.signIn,
      page: () => SignInScreen(),
      binding: AppBindings(),
    ),
    GetPage(
      name: Routes.forgotPassword,
      page: () => ForgotPasswordPage(),
      binding: AppBindings(),
    ),
    GetPage(name: Routes.otp, page: () => OtpPage(), binding: AppBindings()),
    GetPage(
      name: Routes.secureAccount,
      page: () => SecureAccountPage(),
      binding: AppBindings(),
    ),
    GetPage(
      name: Routes.resetSuccess,
      page: () => ResetSuccessPage(),
      binding: AppBindings(),
    ),
    GetPage(
      name: Routes.pages,
      page: () => Pages(),
      binding: AppBindings(),
    ),

    // GetPage(
    //   name: Routes.PROFILE,
    //   page: () => ProfilePage(),
    //   binding: ProfileBinding(),
    // ),
    // You can easily add new routes here
  ];
}
