import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_habit_tracker/%20bindings.dart';
import 'package:smart_habit_tracker/Habits/services/habits_notification_service.dart';
import 'package:smart_habit_tracker/controllers/theme_controller.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/utils.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // Initialize GetStorage
  Get.put(ThemeController()); // Initialize ThemeController
  // Initialize Hive
  await Hive.initFlutter();
  
  final notificationService = HabitsNotificationService('https://smart-habit-be.onrender.com/docs#/notifications');

  Get.put<HabitsNotificationService>(notificationService, permanent: true);

  // Open box for storing todos as JSON maps
  await Hive.openBox('habitBox');
  await Hive.openBox('habitRecordBox');
  await Hive.openBox<Map>('gamificationBox');
  await Hive.openBox<Map>('chartBox');
  await Hive.openBox<Map>('userBox');
  await Hive.openBox<Map>('syncBox');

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
      initialRoute: Routes.habitPreselection,
      getPages: AppPages.routes,
      //home: const SplashScreen(),
    );
  }
}
