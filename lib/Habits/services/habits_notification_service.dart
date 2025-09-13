import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzdata;

class HabitsNotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    tzdata.initializeTimeZones();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );
  }

  Future<void> schedule(
      int id,
      String title,
      String body,
      tz.TZDateTime scheduledDate,
      ) async =>
      await _plugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        const NotificationDetails(android: AndroidNotificationDetails('habit_channel', 'Habits'),),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

  Future<void> cancel(int id) async => await _plugin.cancel(id);
}