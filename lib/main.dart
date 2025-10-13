import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_habit_tracker/Habits/user_interface/home_page.dart';
import 'package:smart_habit_tracker/Habits/user_interface/pages.dart';
import 'package:smart_habit_tracker/bindings.dart';
import 'package:smart_habit_tracker/Habits/services/habits_notification_service.dart';
import 'package:smart_habit_tracker/controllers/theme_controller.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/utils.dart';
import 'package:get_storage/get_storage.dart';
import 'package:workmanager/workmanager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // Initialize GetStorage
  Get.put(ThemeController()); // Initialize ThemeController
  // Initialize Hive
  await Hive.initFlutter();

  final notificationService = HabitsNotificationService();

  if (!kIsWeb) {
    // ⭐ Initialize WorkManager
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: true, // Set to false for production
    );
  }
  // Initialize Work manager first
  // await Workmanager().initialize(
  //   callbackDispatcher,
  //   isInDebugMode: true,
  // );

  await notificationService.initialize();

  Get.put<HabitsNotificationService>(notificationService, permanent: true);

  // Open box for storing todos as JSON maps
  await Hive.openBox('habitBox');
  await Hive.openBox('habitRecordBox');
  await Hive.openBox<Map>('gamificationBox');
  await Hive.openBox<Map>('chartBox');
  await Hive.openBox('userBox');
  await Hive.openBox<Map>('syncBox');
  await Hive.openBox('userSettings');
  await Hive.openBox('notificationBox');
  await Hive.openBox('gameBox');

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final ThemeController themeController = Get.find<ThemeController>();
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Smart Habit Tracker',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeController.themeMode,
      initialBinding: AppBindings(),
     // home: Pages(),
      initialRoute: Routes.splashScreen,
      getPages: AppPages.routes,
    );
  }
}
