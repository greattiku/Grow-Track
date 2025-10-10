import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Authentication/auth_repo.dart';
import 'package:smart_habit_tracker/Authentication/auth_service.dart';
import 'package:smart_habit_tracker/Habits/controllers/bottom_nav_controller.dart';
import 'package:smart_habit_tracker/Habits/controllers/color_picker_controller.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
import 'package:smart_habit_tracker/Habits/repos/notification_repo.dart';
import 'package:smart_habit_tracker/Habits/services/habits_notification_service.dart';
import 'package:smart_habit_tracker/Habits/widgets/calendar_widget.dart';
import 'package:smart_habit_tracker/Profile/profile%20controller.dart';
import 'package:smart_habit_tracker/Profile/profile_repo.dart';

import 'Habits/repos/habit_repository.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/game_repository.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
// Profile stack first
// Get.lazyPut<ProfileService>(() => ProfileService(), fenix: true);
Get.lazyPut<ProfileRepository>(() => ProfileRepository(), fenix: true);
Get.put<ProfileController>(
  ProfileController(Get.find<ProfileRepository>()),
  permanent: true,
);

// Then auth stack
   Get.lazyPut<AuthService>(() => AuthService());
Get.lazyPut<UserRepository>(() => UserRepository(Get.find<AuthService>(),Get.find<ProfileRepository>()));
Get.put<AuthController>(
  AuthController(Get.find<UserRepository>()),
  permanent: true,
);



 
   Get.put<BottomNavController>(
  BottomNavController(),
  permanent: true,
);

    Get.lazyPut<IconPickerController>(
      () => IconPickerController(),
      fenix: true,
    );
    Get.lazyPut<ColorPickerController>(() => ColorPickerController());
 Get.lazyPut<HabitRepository>(
  () => HabitRepository(Hive.box('habitBox'), Hive.box('habitRecordBox')),
  fenix: true,
);
//   Get.put<HabitController>(
//   HabitController(Get.find<HabitRepository>(),),
//   permanent: true,
// );
  // --- Register dependencies ---
   Get.put<HabitsNotificationService>(HabitsNotificationService(), permanent: true);
  Get.put<NotificationRepository>(NotificationRepository(Hive.box('notificationBox')), permanent: true);
Get.put<CalendarController>( CalendarController(), permanent: true);

Get.put<HabitController>(
  HabitController(
    Get.find<HabitRepository>(),
    Get.find<HabitsNotificationService>(),
    Get.find<NotificationRepository>(),
  ),
  permanent: true,
);


    // Get.lazyPut<UserRepository>(() => UserRepository(Get.find<AuthService>()));
    // Get.put<AuthController>(
    //   AuthController(Get.find<UserRepository>()),
    //   permanent: true,
    // );

  Get.put<GameRepository>(GameRepository(), permanent: true);
Get.put<GameController>(GameController(), permanent: true);


    // // 🔹 Profile stack
    // Get.lazyPut<ProfileService>(() => ProfileService(), fenix: true);

    // Get.lazyPut<ProfileRepository>(
    //   () => ProfileRepository(),fenix: true
    // );


    // Get.put<ProfileController>(
    //   ProfileController(Get.find<ProfileRepository>()),permanent: true
    // );

    //please do not delete anything here

    //  final syncBox = Hive.box<Map>('syncBox');

    // final syncRepo = SyncingRepository(syncBox: syncBox);
    // final syncService = SyncService(
    //   syncBox: syncBox,
    //   apiBaseUrl: 'https://YOUR_API_BASE_URL', // <<--- replace
    //   // For Google Drive we will use a token at runtime (see service)
    // );

    //   Get.put<SyncingRepository>(syncRepo, permanent: true);
    //   Get.put<SyncService>(syncService, permanent: true);
    //   Get.put<SyncController>(SyncController(
    //     syncingRepository: syncRepo,
    //     syncService: syncService,
    //   ), permanent: true);
  }
}
