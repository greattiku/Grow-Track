// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// class HabitsNotificationService {
//   final String baseUrl; // e.g. "https://yourapi.com"
//
//   HabitsNotificationService(this.baseUrl);
//
//   // POST → schedule notification
//   Future<void> scheduleHabitReminder({
//     required String habitId,
//     required String habitName,
//   }) async {
//     final url = Uri.parse("$baseUrl/create_habit_reminder_endpoint_notifications_habit_reminder_post");
//
//     final body = {
//       "habit_id": habitId,
//       "habit_name": habitName,
//     };
//
//     try {
//       final response = await http.post(
//         url,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode(body),
//       );
//
//       if (response.statusCode == 200) {
//         print("✅ Notification scheduled for $habitName");
//       } else {
//         print("❌ Failed to schedule: ${response.statusCode} - ${response.body}");
//       }
//     } catch (e) {
//       print("⚠️ Error scheduling notification: $e");
//     }
//   }
//
//   /// Cancel by habit ID when editing
//   Future<void> cancelHabitReminder(String habitId) async {
//     final url = Uri.parse("$baseUrl/cancel");
//
//     try {
//       final response = await http.post(
//         url,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"habit_id": habitId}),
//       );
//
//       if (response.statusCode == 200) {
//         print("✅ Reminder cancelled for habit $habitId");
//       } else {
//         print("❌ Cancel failed: ${response.statusCode} - ${response.body}");
//       }
//     } catch (e) {
//       print("⚠️ Error cancelling: $e");
//     }
//   }
//
//   // GET → fetch notifications/reminders
//   Future<List<Map<String, dynamic>>> fetchReminders() async {
//     final url = Uri.parse("$baseUrl/get_popup_notifications_notifications_popups_get"); // adjust to your actual GET endpoint
//
//     try {
//       final response = await http.get(url);
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//
//         // If your API returns a list
//         return List<Map<String, dynamic>>.from(data);
//
//         // If it returns an object like { "reminders": [...] }
//         // return List<Map<String, dynamic>>.from(data['reminders']);
//       } else {
//         print("❌ Failed to fetch reminders: ${response.statusCode} - ${response.body}");
//         return [];
//       }
//     } catch (e) {
//       print("⚠️ Error fetching reminders: $e");
//       return [];
//     }
//   }
// }
