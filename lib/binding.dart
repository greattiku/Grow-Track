// import 'package:get/get.dart';
// import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
// import 'package:smart_habit_tracker/Authentication/auth_repo.dart';
// import 'package:smart_habit_tracker/Authentication/auth_service.dart';
// import 'package:smart_habit_tracker/Habits/controllers/bottom_nav_controller.dart';
// import 'package:smart_habit_tracker/Habits/controllers/color_picker_controller.dart';
// import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
// import 'package:smart_habit_tracker/Habits/repos/notification_repo.dart';
// import 'package:smart_habit_tracker/Habits/services/habits_notification_service.dart';
// import 'package:smart_habit_tracker/Habits/widgets/calendar_widget.dart';

// import 'Habits/repos/habit_repository.dart';

// class AppBindings extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut<AuthService>(() => AuthService());
//     Get.lazyPut<NotificationRepository>(()=> NotificationRepository(Hive.box('notificationBox')));
//     Get.lazyPut<BottomNavController>(() => BottomNavController());
//     Get.lazyPut<IconPickerController>(() => IconPickerController(), fenix: true);
//     Get.lazyPut<ColorPickerController>(() => ColorPickerController());
//     Get.lazyPut<HabitRepository>(
//             () => HabitRepository(Hive.box('habitBox'), Hive.box('habitRecordBox')),
//         fenix: true //re-create if removed from memory
//     );
//     Get.lazyPut<CalendarController>(()=> CalendarController());
//     Get.lazyPut<HabitController>(() => HabitController(Get.find<HabitRepository>(),
//     Get.find<HabitsNotificationService>(), Get.find<NotificationRepository>()));

//     Get.lazyPut<UserRepository>(() => UserRepository(Get.find<AuthService>()));
//     Get.lazyPut<AuthController>(
//       () => AuthController(Get.find<UserRepository>()),
//     );

//     //please do not delete anything here

//     //  final syncBox = Hive.box<Map>('syncBox');

//     // final syncRepo = SyncingRepository(syncBox: syncBox);
//     // final syncService = SyncService(
//     //   syncBox: syncBox,
//     //   apiBaseUrl: 'https://YOUR_API_BASE_URL', // <<--- replace
//     //   // For Google Drive we will use a token at runtime (see service)
//     // );

//     //   Get.put<SyncingRepository>(syncRepo, permanent: true);
//     //   Get.put<SyncService>(syncService, permanent: true);
//     //   Get.put<SyncController>(SyncController(
//     //     syncingRepository: syncRepo,
//     //     syncService: syncService,
//     //   ), permanent: true);
//   }
// }
