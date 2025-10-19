import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:workmanager/workmanager.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:uuid/uuid.dart';

import '../models/app_notification.dart';
import '../models/habit_model.dart';

enum RepeatType { daily, weekly, monthly }

class HabitsNotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
  FlutterLocalNotificationsPlugin();

  /// Initialize both Workmanager and Local Notifications
  Future<void> initialize() async {
    // initialize timezone package
    tzdata.initializeTimeZones();
    final String localtz = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(localtz));

    const AndroidNotificationChannel workmanagerChannel =
    AndroidNotificationChannel(
      'habits_reminder_workmanager_channel',
      'Habits Reminder WorkManager Notifications',
      description: 'Notifications triggered by WorkManager',
      importance: Importance.high,
      enableVibration: true,
      playSound: true,
    );

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(workmanagerChannel);
    }

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();

    const initSettings = InitializationSettings(
      android: android,
      iOS: ios,
    );

    await _notifications.initialize(initSettings);

    await requestPermissions();
  }

  Future<void> requestPermissions() async {
    // Request Android 13+ notification permissions
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      await androidPlugin.requestNotificationsPermission();
      await androidPlugin.requestExactAlarmsPermission();
    }

    // Request iOS permissions
    final iosPlugin = _notifications
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  /// General scheduler

  Future<void> scheduleHabitReminder(Habit habit) async {
    if (habit.reminderTime == null) return;

    final now = tz.TZDateTime.now(tz.local);

    // Build a tz datetime for today with the habit’s reminder time
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      habit.reminderTime!.hour,
      habit.reminderTime!.minute,
    );

    // If the time has already passed today, schedule it for tomorrow
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    final delay = scheduled.difference(now);
    final uniqueName = 'habit_reminder_${habit.id}';

    await Workmanager().registerOneOffTask(
      uniqueName,
      'habitNotificationTask',
      initialDelay: delay,
      inputData: {
        'habitId': habit.id,
        'title': 'Reminder: ${habit.title}',
        'body': habit.reminderMessage ?? 'Don’t forget your habit!',
        'frequency': habit.frequency.name, // daily, weekly, monthly
      },
      constraints: Constraints(
        networkType: NetworkType.notRequired,
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresDeviceIdle: false,
        requiresStorageNotLow: false,
      ),
    );

    debugPrint("✅ Scheduled ${habit.title} at $scheduled (in $delay)");
  }


  // Future<void> scheduleHabitReminder(Habit habit) async {
  //   final tz.TZDateTime scheduled =
  //   tz.TZDateTime.from(habit.reminderTime!, tz.local);
  //   final now = tz.TZDateTime.now(tz.local);
  //
  //   final scheduledTime = habit.reminderTime!;
  //   final delay = scheduledTime.difference(now);
  //   final uniqueName = 'habit_reminder_${habit.id}';
  //
  //   if(scheduled.isBefore(tz.TZDateTime.now(tz.local))){
  //     return;
  //   }
  //
  //   await Workmanager().registerOneOffTask(
  //     uniqueName,
  //     'habitNotificationTask',
  //     initialDelay: delay,
  //     inputData: {
  //       'habitId': habit.id,
  //       'title': 'Reminder: ${habit.title}',
  //       'body': habit.reminderMessage ?? 'Don’t forget your habit!',
  //       'frequency': habit.frequency.name, // daily, weekly, monthly
  //     },
  //     constraints: Constraints(
  //       networkType: NetworkType.notRequired,
  //       requiresBatteryNotLow: false,
  //       requiresCharging: false,
  //       requiresDeviceIdle: false,
  //       requiresStorageNotLow: false,
  //     ),
  //   );
  // }

  /// Cancel reminders for a habit (edit/delete)
  Future<void> cancelHabitReminder(String habitId) async {
    final uniqueName = 'habit_reminder_$habitId';
    await Workmanager().cancelByUniqueName(uniqueName);
  }
}

/// Worker callback
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    await Hive.initFlutter();
    final notifBox = await Hive.openBox('notificationBox');

    final notifications = FlutterLocalNotificationsPlugin();

    // MUST initialize before showing
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);
    await notifications.initialize(initSettings);

    if (task == 'habitNotificationTask') {
      final title = inputData?['title'] ?? 'Habit Reminder';
      final body = inputData?['body'] ?? '';
      final habitId = inputData?['habitId'] ?? '';
      //final frequency = inputData?['frequency'];

      const androidDetails = AndroidNotificationDetails(
        'habit_channel',
        'Habit reminders',
        channelDescription: 'Remind users of habits',
        importance: Importance.high,
        priority: Priority.high,
      );
      const details = NotificationDetails(android: androidDetails);

      // 1️⃣ Show the system notification
      await notifications.show(
        habitId.hashCode,
        title,
        body,
        details,
      );

      // 2️⃣ Save notification in Hive → this triggers ValueListenableBuilder
      final appNotification = AppNotification(
        id: const Uuid().v4(),
        title: title,
        body: body,
        timestamp: DateTime.now(),
        read: false,
      );

      await notifBox.put(appNotification.id, appNotification.toJson());
      debugPrint("📌 Notification saved: ${appNotification.toJson()}");

      // (optional) Reschedule logic for recurring habits can go here
    }

    return true;
  });
}

