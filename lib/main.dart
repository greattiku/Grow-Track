import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_habit_tracker/bindings.dart';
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
<<<<<<< HEAD
      initialRoute: Routes.splashScreen,
=======
      initialRoute: Routes.habitPreselection,
>>>>>>> a107f97ba60f985666c7b0f6bd5a11454fcaad2e
      getPages: AppPages.routes,
    );
  }
}
