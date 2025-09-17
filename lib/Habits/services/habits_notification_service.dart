// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest_all.dart' as tzdata;
// import '../models/habit_model.dart';
// import 'package:workmanager/workmanager.dart';
//
// import 'notification_callback.dart';
//
// const resetTask = "resetHabitsTask";
//
// class HabitsNotificationService {
//   static final FlutterLocalNotificationsPlugin _plugin =
//   FlutterLocalNotificationsPlugin();
//
//   static Future<void> init() async {
//     // Initialize timezone data
//     tzdata.initializeTimeZones();
//
//     // Android init
//     const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     // iOS init
//     const iosInit = DarwinInitializationSettings();
//
//     // Plugin init
//     const initSettings = InitializationSettings(
//       android: androidInit,
//       iOS: iosInit,
//     );
//
//     await _plugin.initialize(initSettings);
//
//     // Register background worker
//     await Workmanager().initialize(callbackDispatcher);
//
//     // Periodic reset (every day at midnight + 5 minutes)
//     await Workmanager().registerPeriodicTask(
//       "habit-reset-task",
//       resetTask,
//       frequency: const Duration(hours: 24),
//       initialDelay: const Duration(minutes: 5),
//       existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
//     );
//   }
//
//   /// Cancel ALL notifications
//   Future<void> cancelAll() async {
//     await _plugin.cancelAll();
//   }
//
//   /// Cancel by habit ID
//   Future<void> cancelById(String habitId) async {
//     final nid = habitId.hashCode & 0x7fffffff;
//     await _plugin.cancel(nid);
//   }
//
//   /// Schedule reminder for habit
//   Future<void> scheduleHabitReminder(Habit habit) async {
//     final nid = habit.id.hashCode & 0x7fffffff;
//     final reminder = habit.reminderTime; // DateTime (time-of-day matters)
//     final now = DateTime.now();
//
//     DateTime scheduleTime;
//
//     switch (habit.frequency) {
//       case HabitFrequency.daily:
//         scheduleTime = DateTime(
//           now.year,
//           now.month,
//           now.day,
//           reminder.hour,
//           reminder.minute,
//         );
//         if (scheduleTime.isBefore(now)) {
//           scheduleTime = scheduleTime.add(const Duration(days: 1));
//         }
//         await _plugin.zonedSchedule(
//           nid,
//           habit.title,
//           habit.reminderMessage ?? 'Reminder',
//           tz.TZDateTime.from(scheduleTime, tz.local),
//           const NotificationDetails(
//             android: AndroidNotificationDetails(
//               'habit_channel',
//               'Habit Reminders',
//               channelDescription: 'Notifications to remind about habits',
//               importance: Importance.max,
//               priority: Priority.high,
//             ),
//             iOS: DarwinNotificationDetails(),
//           ),
//           androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//           matchDateTimeComponents: DateTimeComponents.time, // repeats daily
//         );
//         break;
//
//       case HabitFrequency.weekly:
//         if (habit.weekDays != null && habit.weekDays!.isNotEmpty) {
//           for (final weekday in habit.weekDays!) {
//             final schedule = _nextWeeklyOccurrence(reminder, weekday);
//             await _plugin.zonedSchedule(
//               nid + weekday, // unique ID per weekday
//               habit.title,
//               habit.reminderMessage ?? 'Reminder',
//               tz.TZDateTime.from(schedule, tz.local),
//               const NotificationDetails(
//                 android: AndroidNotificationDetails(
//                   'habit_channel',
//                   'Habit Reminders',
//                   channelDescription: 'Notifications to remind about habits',
//                   importance: Importance.max,
//                   priority: Priority.high,
//                 ),
//                 iOS: DarwinNotificationDetails(),
//               ),
//               androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//               matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
//             );
//           }
//         }
//         break;
//
//       case HabitFrequency.monthly:
//         if (habit.monthlyDay != null) {
//           final day = habit.monthlyDay!;
//           scheduleTime = DateTime(
//             now.year,
//             now.month,
//             day,
//             reminder.hour,
//             reminder.minute,
//           );
//           if (scheduleTime.isBefore(now)) {
//             scheduleTime = DateTime(
//               now.year,
//               now.month + 1,
//               day,
//               reminder.hour,
//               reminder.minute,
//             );
//           }
//           await _plugin.zonedSchedule(
//             nid,
//             habit.title,
//             habit.reminderMessage ?? 'Reminder',
//             tz.TZDateTime.from(scheduleTime, tz.local),
//             const NotificationDetails(
//               android: AndroidNotificationDetails(
//                 'habit_channel',
//                 'Habit Reminders',
//                 channelDescription: 'Notifications to remind about habits',
//                 importance: Importance.max,
//                 priority: Priority.high,
//               ),
//               iOS: DarwinNotificationDetails(),
//             ),
//             androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//             matchDateTimeComponents: DateTimeComponents.dayOfMonthAndTime,
//           );
//         }
//         break;
//     }
//   }
//
//   /// Compute next occurrence of given weekday
//   DateTime _nextWeeklyOccurrence(DateTime reminder, int weekday) {
//     final now = DateTime.now();
//     int diff = weekday - now.weekday;
//     if (diff < 0) diff += 7;
//     final candidate = DateTime(
//       now.year,
//       now.month,
//       now.day,
//       reminder.hour,
//       reminder.minute,
//     ).add(Duration(days: diff));
//     return candidate;
//   }
// }
