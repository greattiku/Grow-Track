import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Authentication/auth_repo.dart';
import 'package:smart_habit_tracker/Authentication/auth_service.dart';

import 'Habits/controllers/bottom_nav_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // // Controllers
    // Get.lazyPut<AuthController>(() => AuthController());
    // Get.lazyPut<ProfileController>(() => ProfileController());
    // Get.lazyPut<CertificateController>(() => CertificateController());
    // Get.lazyPut<ThemeController>(() => ThemeController());
    Get.lazyPut<AuthService>(() => AuthService());
    Get.lazyPut<BottomNavController>(() => BottomNavController());
    Get.lazyPut<UserRepository>(() => UserRepository(Get.find<AuthService>()));
    Get.lazyPut<AuthController>(
      () => AuthController(Get.find<UserRepository>()),
    );
    // // Repositories
    // Get.lazyPut<AuthRepository>(() => AuthRepository());
    // Get.lazyPut<ProfileRepository>(() => ProfileRepository());
    // Get.lazyPut<CertificateRepository>(() => CertificateRepository());

    // // Services
    // Get.lazyPut<ApiService>(() => ApiService());
  }
}
