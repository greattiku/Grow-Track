// lib/routes/pages.dart

import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/achievementscreen.dart';
import 'package:smart_habit_tracker/Profile/account_aboutus.dart';
import 'package:smart_habit_tracker/Profile/account_privacy.dart';
import 'package:smart_habit_tracker/Profile/account_settings.dart';
import 'package:smart_habit_tracker/Profile/profile_details.dart';
import 'package:smart_habit_tracker/Profile/support.dart';
import 'package:smart_habit_tracker/bindings.dart';
import 'package:smart_habit_tracker/Authentication/forgot_password.dart';
import 'package:smart_habit_tracker/Authentication/otp.dart';
import 'package:smart_habit_tracker/Authentication/reset_successpage.dart';
import 'package:smart_habit_tracker/Authentication/screens/sign_in_screen.dart';
import 'package:smart_habit_tracker/Authentication/screens/sign_up_screen.dart';
import 'package:smart_habit_tracker/Authentication/secure_accontPage.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habit_form.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habit_log_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/habit_preselection_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/notification_page.dart';
import 'package:smart_habit_tracker/Onboarding/onboarding_screen.dart';
import 'package:smart_habit_tracker/Onboarding/splash_screen.dart';
import 'package:smart_habit_tracker/Gamification/daily_claim_screen.dart';
import 'package:smart_habit_tracker/Gamification/point_history.dart';
import 'package:smart_habit_tracker/Onboarding/onboarding_screen.dart';
import 'package:smart_habit_tracker/Onboarding/splash_screen.dart';
import 'package:smart_habit_tracker/Profile/account_profile.dart';

import '../Habits/user_interface/pages.dart';

// lib/routes/routes.dart

abstract class Routes {
  static const splashScreen = '/splashScreen';
  static const onboarding = '/onboarding';
  static const home = '/homePage';
  static const habitForm = '/habitForm';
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
  static const achievement = '/achievement';
  static const dailyClaim = '/dailyClaim';
  static const accountProfile = '/accountProfile';
  static const notification = '/notification';
  static const pointHistory = '/pointHistory';
  static const aboutUs = '/aboutUs';
  static const settings = '/settings';
  static const support= '/support';
  static const privacyPolicy = '/privacyPolicy';
  static const logOut= '/logout';
  static const habitPreselection = '/habitPreselection';
  static const profileDetails = '/profileDetails';
  static const habitLog = '/habitLog';
  static const notificationsPage = '/notificationsPage';
}

class AppPages {
  static final routes = <GetPage>[
    GetPage(
      name: '/',
      page: () => SplashScreen(),
    ),
    GetPage(
      name: Routes.onboarding,
      page: () => OnboardingScreen(),
    ),
    GetPage(
      name: Routes.habitForm,
      page: () => HabitForm.fromRoute(), // Use the .fromRoute() constructor so that we can edit form page
     
    ),
    GetPage(
      name: Routes.habitPreselection,
      page: () => HabitPreselectionPage(),
    ),
    GetPage(
      name: Routes.achievement,
      page: () => AchievementsScreen(),
    ),
    GetPage(
      name: Routes.habitLog,
      page: () => HabitLogPage(habit: Get.arguments),
      binding: AppBindings(),
    ),
    GetPage(
      name: Routes.notificationsPage,
      page: () => NotificationPage(),
      binding: AppBindings(),
    ),
    // GetPage(
    //   name: Routes.home,
    //   page: () => homePage(),
    //   binding: AppBindings(), // Bindings are defined per route
    // ),
    GetPage(
      name: Routes.signUp,
      page: () => SignUpScreen(),
    ),
    GetPage(
      name: Routes.signIn,
      page: () => SignInScreen(),
    ),
    GetPage(
      name: Routes.forgotPassword,
      page: () => ForgotPasswordPage(),
      binding: AppBindings(),
    ),
    GetPage(name: Routes.otp, page: () => OtpPage(),),
    GetPage(
      name: Routes.secureAccount,
      page: () => SecureAccountPage(),
    ),
    GetPage(
      name: Routes.resetSuccess,
      page: () => ResetSuccessPage(),
    ),
    GetPage(name: Routes.pages, page: () => Pages(), ),

    GetPage(
      name: Routes.dailyClaim,
      page: () => DailyClaimScreen(),
    ),
        GetPage(
      name: Routes.accountProfile,
      page: () => AccountScreen(),
    ),
        GetPage(
      name: Routes.pointHistory,
      page: () => PointHistoryScreen(),
    ),
            GetPage(
      name: Routes.aboutUs,
      page: () => AccountAboutus(),
    ),
                GetPage(
      name: Routes.privacyPolicy,
      page: () => AccountPrivacy(),
    ),
                GetPage(
      name: Routes.settings,
      page: () => AccountSettings(),
    ),
                GetPage(
      name: Routes.support,
      page: () => AccountSupport(),
    ),
                    GetPage(
      name: Routes.profileDetails,
      page: () => ProfileScreen(),
    ),
  ];
}
