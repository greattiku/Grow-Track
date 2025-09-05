// lib/routes/pages.dart

import 'package:get/get.dart';

// lib/routes/routes.dart

abstract class Routes {
  static const HOME = '/home';
  static const SIGN_UP = '/signup';
  static const SIGN_IN = '/signin';
  static const PROFILE = '/profile';
  static const CARD_STREAK = '/cardStreak'; // Example of adding more routes
}

class AppPages {
  static final routes = <GetPage>[
    // GetPage(
    //   name: Routes.HOME,
    //   page: () => HomePage(),
    //   binding: HomeBinding(), // Bindings are defined per route
    // ),
    // GetPage(
    //   name: Routes.SIGN_UP,
    //   page: () => SignUpPage(),
    //   binding: AuthBinding(),
    // ),
    // GetPage(
    //   name: Routes.SIGN_IN,
    //   page: () => SignInPage(),
    //   binding: AuthBinding(),
    // ),
    // GetPage(
    //   name: Routes.PROFILE,
    //   page: () => ProfilePage(),
    //   binding: ProfileBinding(),
    // ),
    // You can easily add new routes here
  ];
}
