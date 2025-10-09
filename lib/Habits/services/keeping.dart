// import 'package:flutter/material.dart';
// import 'package:workmanager/workmanager.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest_all.dart' as tzdata;
// import 'package:flutter_timezone/flutter_timezone.dart';
//
// import '../models/habit_model.dart';
//
// enum RepeatType { daily, weekly, monthly }
//
// class HabitsNotificationService {
//   static final FlutterLocalNotificationsPlugin _notifications =
//   FlutterLocalNotificationsPlugin();
//
//   /// Initialize both Workmanager and Local Notifications
//   Future<void> initialize() async {
//
//     //initialize timezone package
//     tzdata.initializeTimeZones();
//     final String localtz = await FlutterTimezone.getLocalTimezone();
//     tz.setLocalLocation(tz.getLocation(localtz));
//
//     const AndroidNotificationChannel workmanagerChannel = AndroidNotificationChannel(
//       'habits_reminder_workmanager_channel',
//       'Habits Reminder WorkManager Notifications',
//       description: 'Notifications triggered by WorkManager',
//       importance: Importance.high,
//       enableVibration: true,
//       playSound: true,
//     );
//
//     final androidPlugin = _notifications.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
//     if (androidPlugin != null) {
//       await androidPlugin.createNotificationChannel(workmanagerChannel);
//     }
//
//     const android = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const ios = DarwinInitializationSettings();
//
//     const initSettings = InitializationSettings(
//       android: android,
//       iOS: ios,
//     );
//
//     await _notifications.initialize(
//       initSettings,
//     );
//     // // Local notifications setup
//     // const androidSettings = AndroidInitializationSettings(
//     //     '@mipmap/ic_launcher');
//     // const initSettings = InitializationSettings(android: androidSettings);
//     // await _notifications.initialize(initSettings);
//
//     await requestPermissions();
//   }
//
//   Future<void> requestPermissions() async {
//     // Request Android 13+ notification permissions
//     final androidPlugin = _notifications
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>();
//     if (androidPlugin != null) {
//       await androidPlugin.requestNotificationsPermission();
//       await androidPlugin.requestExactAlarmsPermission();
//     }
//     // Request iOS permissions
//     final iosPlugin = _notifications
//         .resolvePlatformSpecificImplementation<
//         IOSFlutterLocalNotificationsPlugin>();
//     if (iosPlugin != null) {
//       await iosPlugin.requestPermissions(
//         alert: true,
//         badge: true,
//         sound: true,
//       );
//     }
//   }
//
//   /// General scheduler
//   Future<void> scheduleHabitReminder(Habit habit) async {
//
//     final tz.TZDateTime scheduled = tz.TZDateTime.from(habit.reminderTime!, tz.local);
//     final now = tz.TZDateTime.now(tz.local);
//
//     final scheduledTime = habit.reminderTime!;
//
//     final delay = scheduledTime.difference(now);
//     final uniqueName = 'habit_reminder_${habit.id}';
//
//     await Workmanager().registerOneOffTask(
//       uniqueName,
//       'habitNotificationTask',
//       initialDelay: delay,
//       inputData: {
//         'habitId': habit.id,
//         'title': 'Reminder: ${habit.title}',
//         'body': habit.reminderMessage ?? 'Don’t forget your habit!',
//         'frequency': habit.frequency.name, // daily, weekly, monthly
//       },
//       constraints: Constraints(
//         networkType: NetworkType.notRequired,
//         requiresBatteryNotLow: false,
//         requiresCharging: false,
//         requiresDeviceIdle: false,
//         requiresStorageNotLow: false,
//       ),
//     );
//   }
//
//   /// Cancel reminders for a habit (edit/delete)
//   Future<void> cancelHabitReminder(String habitId) async {
//     final uniqueName = 'habit_reminder_$habitId';
//     await Workmanager().cancelByUniqueName(uniqueName);
//   }
//
// }
//
// /// Worker callback
// @pragma('vm:entry-point')
// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//     final notifications = FlutterLocalNotificationsPlugin();
//
//     // 🔹 MUST initialize before showing
//     const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const initSettings = InitializationSettings(android: androidSettings);
//     await notifications.initialize(initSettings);
//
//     if (task == 'habitNotificationTask') {
//       final title = inputData?['title'] ?? 'Habit Reminder';
//       final body = inputData?['body'] ?? '';
//       final habitId = inputData?['habitId'] ?? 0;
//       final frequency = inputData?['frequency'];
//
//       const androidDetails = AndroidNotificationDetails(
//         'habit_channel',
//         'Habit reminders',
//         channelDescription: 'Remind users of habits',
//         importance: Importance.high,
//         priority: Priority.high,
//       );
//       const details = NotificationDetails(android: androidDetails);
//
//       await notifications.show(
//         habitId.hashCode,
//         title,
//         body,
//         details,
//       );
//
//       // 🔄 Reschedule if recurring
//       if (frequency != null) {
//         Duration nextDelay;
//         switch (frequency) {
//           case 'daily':
//             nextDelay = const Duration(days: 1);
//             break;
//           case 'weekly':
//             nextDelay = const Duration(days: 7);
//             break;
//           case 'monthly':
//             nextDelay = const Duration(days: 30); // simplify monthly
//             break;
//           default:
//             return Future.value(true);
//         }
//
//         await Workmanager().registerOneOffTask(
//           'habit_reminder_$habitId',
//           'habitNotificationTask',
//           initialDelay: nextDelay,
//           inputData: inputData,
//         );
//       }
//     }
//
//     return Future.value(true);
//   });
// }
//


// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:smart_habit_tracker/Habits/repos/notification_repo.dart';
// import 'package:workmanager/workmanager.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest_all.dart' as tzdata;
// import 'package:flutter_timezone/flutter_timezone.dart';
//
// import '../models/app_notification.dart';
// import '../models/habit_model.dart';
//
// enum RepeatType { daily, weekly, monthly }
//
// class HabitsNotificationService {
//   static final FlutterLocalNotificationsPlugin _notifications =
//   FlutterLocalNotificationsPlugin();
//
//   /// Initialize both Workmanager and Local Notifications
//   Future<void> initialize() async {
//     tzdata.initializeTimeZones();
//     final String localtz = await FlutterTimezone.getLocalTimezone();
//     tz.setLocalLocation(tz.getLocation(localtz));
//
//     const AndroidNotificationChannel workmanagerChannel =
//     AndroidNotificationChannel(
//       'habits_reminder_workmanager_channel',
//       'Habits Reminder WorkManager Notifications',
//       description: 'Notifications triggered by WorkManager',
//       importance: Importance.high,
//       enableVibration: true,
//       playSound: true,
//     );
//
//     final androidPlugin =
//     _notifications.resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>();
//     if (androidPlugin != null) {
//       await androidPlugin.createNotificationChannel(workmanagerChannel);
//     }
//
//     const android = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const ios = DarwinInitializationSettings();
//
//     const initSettings = InitializationSettings(
//       android: android,
//       iOS: ios,
//     );
//
//     await _notifications.initialize(initSettings);
//
//     //await requestPermissions();
//   }
//
//   Future<void> requestPermissions() async {
//     final androidPlugin = _notifications
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>();
//     if (androidPlugin != null) {
//       await androidPlugin.requestNotificationsPermission();
//       await androidPlugin.requestExactAlarmsPermission();
//     }
//
//     final iosPlugin = _notifications
//         .resolvePlatformSpecificImplementation<
//         IOSFlutterLocalNotificationsPlugin>();
//     if (iosPlugin != null) {
//       await iosPlugin.requestPermissions(
//         alert: true,
//         badge: true,
//         sound: true,
//       );
//     }
//   }
//
//   /// General scheduler
//   Future<void> scheduleHabitReminder(Habit habit) async {
//     if (habit.reminderTime == null) return;
//
//     final now = tz.TZDateTime.now(tz.local);
//     final scheduled = tz.TZDateTime.from(habit.reminderTime!, tz.local);
//
//     // If reminder time has already passed for today, push it forward
//     var delay = scheduled.isBefore(now)
//         ? scheduled.add(const Duration(days: 1)).difference(now)
//         : scheduled.difference(now);
//
//     final uniqueName = 'habit_reminder_${habit.id}';
//
//     // Cancel old before rescheduling
//     await cancelHabitReminder(habit.id);
//
//     await Workmanager().registerOneOffTask(
//       uniqueName,
//       'habitNotificationTask',
//       initialDelay: delay,
//       inputData: {
//         'habitId': habit.id,
//         'title': 'Reminder: ${habit.title}',
//         'body': habit.reminderMessage ?? 'Don’t forget your habit!',
//         'frequency': habit.frequency.name, // daily, weekly, monthly
//         'weekdays': habit.weekDays?.join(','), // for smarter weekly reschedule
//       },
//     );
//   }
//
//   /// Cancel reminders for a habit (edit/delete)
//   Future<void> cancelHabitReminder(String habitId) async {
//     final uniqueName = 'habit_reminder_$habitId';
//     await Workmanager().cancelByUniqueName(uniqueName);
//   }
// }
//
// /// Worker callback
// @pragma('vm:entry-point')
// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//     await Hive.initFlutter();
//     final notifBox = await Hive.openBox('notificationBox');
//     final notificationStore = NotificationRepository(notifBox);
//     final notifications = FlutterLocalNotificationsPlugin();
//
//     const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const initSettings = InitializationSettings(android: androidSettings);
//     await notifications.initialize(initSettings);
//
//     if (task == 'habitNotificationTask') {
//       final title = inputData?['title'] ?? 'Habit Reminder';
//       final body = inputData?['body'] ?? '';
//       final habitId = inputData?['habitId'] ?? '0';
//       final frequency = inputData?['frequency'];
//       final weekdaysStr = inputData?['weekdays'];
//       final weekdays = weekdaysStr != null && weekdaysStr.isNotEmpty
//           ? weekdaysStr.split(',').map(int.parse).toList()
//           : <int>[];
//
//       const androidDetails = AndroidNotificationDetails(
//         'habit_channel',
//         'Habit reminders',
//         channelDescription: 'Remind users of habits',
//         importance: Importance.high,
//         priority: Priority.high,
//       );
//       const details = NotificationDetails(android: androidDetails);
//
//       await notifications.show(
//         habitId.hashCode,
//         title,
//         body,
//         details,
//       );
//
//       // ✅ Save notification in Hive
//       final appNotification = AppNotification(
//         title: title,
//         body: body,
//         timestamp: DateTime.now(),
//         read: false,
//       );
//       await notificationStore.addNotification(appNotification);
//
//       // 🔄 Smarter rescheduling
//       if (frequency != null) {
//         Duration nextDelay;
//
//         switch (frequency) {
//           case 'daily':
//             nextDelay = const Duration(days: 1);
//             break;
//
//           case 'weekly':
//             if (weekdays.isEmpty) {
//               nextDelay = const Duration(days: 7);
//             } else {
//               final now = DateTime.now();
//               final today = now.weekday;
//               int daysUntilNext = 7;
//
//               for (var w in weekdays) {
//                 final diff = (w - today) % 7;
//                 if (diff > 0 && diff < daysUntilNext) {
//                   daysUntilNext = diff;
//                 }
//               }
//               // if none ahead, loop to next week
//               if (daysUntilNext == 7) daysUntilNext = (weekdays.first - today) % 7;
//
//               nextDelay = Duration(days: daysUntilNext);
//             }
//             break;
//
//           case 'monthly':
//             nextDelay = const Duration(days: 30);
//             break;
//
//           default:
//             return Future.value(true);
//         }
//
//         await Workmanager().registerOneOffTask(
//           'habit_reminder_$habitId',
//           'habitNotificationTask',
//           initialDelay: nextDelay,
//           inputData: inputData,
//         );
//       }
//     }
//
//     return Future.value(true);
//   });
// }










// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:workmanager/workmanager.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest_all.dart' as tzdata;
// import 'package:flutter_timezone/flutter_timezone.dart';
//
// import '../models/app_notification.dart';
// import '../models/habit_model.dart';
// import '../repos/notification_repo.dart';
//
// enum RepeatType { daily, weekly, monthly }
//
// class HabitsNotificationService {
//   static final FlutterLocalNotificationsPlugin _notifications =
//   FlutterLocalNotificationsPlugin();
//
//   /// Initialize both Workmanager and Local Notifications
//   Future<void> initialize() async {
//
//     //initialize timezone package
//     tzdata.initializeTimeZones();
//     final String localtz = await FlutterTimezone.getLocalTimezone();
//     tz.setLocalLocation(tz.getLocation(localtz));
//
//     const AndroidNotificationChannel workmanagerChannel = AndroidNotificationChannel(
//       'habits_reminder_workmanager_channel',
//       'Habits Reminder WorkManager Notifications',
//       description: 'Notifications triggered by WorkManager',
//       importance: Importance.high,
//       enableVibration: true,
//       playSound: true,
//     );
//
//     final androidPlugin = _notifications.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
//     if (androidPlugin != null) {
//       await androidPlugin.createNotificationChannel(workmanagerChannel);
//     }
//
//     const android = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const ios = DarwinInitializationSettings();
//
//     const initSettings = InitializationSettings(
//       android: android,
//       iOS: ios,
//     );
//
//     await _notifications.initialize(
//       initSettings,
//     );
//     // // Local notifications setup
//     // const androidSettings = AndroidInitializationSettings(
//     //     '@mipmap/ic_launcher');
//     // const initSettings = InitializationSettings(android: androidSettings);
//     // await _notifications.initialize(initSettings);
//
//     await requestPermissions();
//   }
//
//   Future<void> requestPermissions() async {
//     // Request Android 13+ notification permissions
//     final androidPlugin = _notifications
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>();
//     if (androidPlugin != null) {
//       await androidPlugin.requestNotificationsPermission();
//       await androidPlugin.requestExactAlarmsPermission();
//     }
//     // Request iOS permissions
//     final iosPlugin = _notifications
//         .resolvePlatformSpecificImplementation<
//         IOSFlutterLocalNotificationsPlugin>();
//     if (iosPlugin != null) {
//       await iosPlugin.requestPermissions(
//         alert: true,
//         badge: true,
//         sound: true,
//       );
//     }
//   }
//
//   /// General scheduler
//   Future<void> scheduleHabitReminder(Habit habit) async {
//
//     final tz.TZDateTime scheduled = tz.TZDateTime.from(habit.reminderTime!, tz.local);
//     final now = tz.TZDateTime.now(tz.local);
//
//     final scheduledTime = habit.reminderTime!;
//
//     final delay = scheduledTime.difference(now);
//     final uniqueName = 'habit_reminder_${habit.id}';
//
//     await Workmanager().registerOneOffTask(
//       uniqueName,
//       'habitNotificationTask',
//       initialDelay: delay,
//       inputData: {
//         'habitId': habit.id,
//         'title': 'Reminder: ${habit.title}',
//         'body': habit.reminderMessage ?? 'Don’t forget your habit!',
//         'frequency': habit.frequency.name, // daily, weekly, monthly
//       },
//       constraints: Constraints(
//         networkType: NetworkType.notRequired,
//         requiresBatteryNotLow: false,
//         requiresCharging: false,
//         requiresDeviceIdle: false,
//         requiresStorageNotLow: false,
//       ),
//     );
//   }
//
//   /// Cancel reminders for a habit (edit/delete)
//   Future<void> cancelHabitReminder(String habitId) async {
//     final uniqueName = 'habit_reminder_$habitId';
//     await Workmanager().cancelByUniqueName(uniqueName);
//   }
//
// }
//
// /// Worker callback
// @pragma('vm:entry-point')
// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//
//     await Hive.initFlutter();
//     final notifBox = await Hive.openBox('notificationBox');
//     //final notificationStore = NotificationRepository(notifBox);
//     final notifications = FlutterLocalNotificationsPlugin();
//
//     //final notifications = FlutterLocalNotificationsPlugin();
//
//     // 🔹 MUST initialize before showing
//     const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const initSettings = InitializationSettings(android: androidSettings);
//     await notifications.initialize(initSettings);
//
//     if (task == 'habitNotificationTask') {
//       final title = inputData?['title'] ?? 'Habit Reminder';
//       final body = inputData?['body'] ?? '';
//       final habitId = inputData?['habitId'] ?? 0;
//       final frequency = inputData?['frequency'];
//
//       const androidDetails = AndroidNotificationDetails(
//         'habit_channel',
//         'Habit reminders',
//         channelDescription: 'Remind users of habits',
//         importance: Importance.high,
//         priority: Priority.high,
//       );
//       const details = NotificationDetails(android: androidDetails);
//
//       await notifications.show(
//         habitId.hashCode,
//         title,
//         body,
//         details,
//       );
//
//       // ✅ Save notification in Hive
//       final appNotification = AppNotification(
//         title: title,
//         body: body,
//         timestamp: DateTime.now(),
//         read: false,
//       );
//       await notifBox.put(appNotification.id, appNotification.toJson());
//       print("📌 Notification saved: ${appNotification.toJson()}");
// //
//
//       // // 🔄 Reschedule if recurring
//       if (frequency != null) {
//         Duration nextDelay;
//         switch (frequency) {
//           case 'daily':
//             nextDelay = const Duration(days: 1);
//             break;
//           case 'weekly':
//             nextDelay = const Duration(days: 7);
//             break;
//           case 'monthly':
//             nextDelay = const Duration(days: 30); // simplify monthly
//             break;
//           default:
//             return Future.value(true);
//         }
//
//         await Workmanager().registerOneOffTask(
//           'habit_reminder_$habitId',
//           'habitNotificationTask',
//           initialDelay: nextDelay,
//           inputData: inputData,
//         );
//       }
//     }
//
//     return Future.value(true);
//   });
// }


