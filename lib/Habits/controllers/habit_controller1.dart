// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:smart_habit_tracker/Habits/services/old_habits_notification_service.dart';
// import '../models/habit_model.dart';
// import '../repos/habit_repository.dart';
// import 'package:timezone/timezone.dart' as tz;
//
//
// class HabitController1 extends GetxController {
//   final HabitRepository repository;
//   //final HabitsNotificationService notificationService;
//   final RxList<Habit> habits = <Habit>[].obs; //flat list of all habits
//
//
//   HabitController1(this.repository);
//
//   @override
//   void onInit() {
//     super.onInit();
//     habits.assignAll(repository.getAllHabits());
//   }
//
//   // Future<void> _scheduleReminder(Habit habit) async {
//   //   final timeParts = TimeOfDay(
//   //     hour: int.parse(habit.reminderTime.split(':')[0]),
//   //     minute: int.parse(habit.reminderTime.split(':')[1].split(' ')[0]),
//   //   );
//   //   // Build next tz.TZDateTime based on frequency and user settings...
//   //   // For brevity, schedule daily at that time:
//   //   final now = tz.TZDateTime.now(tz.local);
//   //   var scheduled = tz.TZDateTime(
//   //     tz.local,
//   //     now.year,
//   //     now.month,
//   //     now.day,
//   //     timeParts.hour,
//   //     timeParts.minute,
//   //   );
//   //   if (scheduled.isBefore(now)) scheduled = scheduled.add(const Duration(days: 1));
//   //
//   //   await notificationService.cancel(habit.hashCode);
//   //   await notificationService.schedule(
//   //     habit.hashCode,
//   //     habit.title,
//   //     habit.reminderMessage!,
//   //     scheduled,
//   //   );
//   // }
//
//
//   /// Add new habit
//   Future<void> addHabit(Habit habit) async {
//     await repository.addHabit(habit);
//     habits.add(habit);
//   }
//
//   /// Delete habit
//   Future<void> deleteHabit(Habit habit) async {
//     await repository.deleteHabit(habit.id);
//     habits.remove(habit);
//   }
//
//   /// Toggle done state
//   // Future<void> toggleHabitDone(Habit habit) async {
//   //   final now = DateTime.now();
//   //   final today = DateTime(now.year, now.month, now.day);
//   //
//   //   final alreadyDone = habit.endDate.any((d) =>
//   //   d.year == today.year && d.month == today.month && d.day == today.day);
//   //
//   //   if (alreadyDone) {
//   //     habit.doneDates.removeWhere((d) =>
//   //     d.year == today.year && d.month == today.month && d.day == today.day);
//   //   } else {
//   //     habit.doneDates.add(today);
//   //   }
//   //
//   //   //await repository.updateHabit(habit);
//   //   habits.refresh();
//   // }
//
//   /// Calculate progress
//   // double calculateProgress(Habit habit) {
//   //   if (habit.doneDates.isEmpty) return 0;
//   //
//   //   final start = habit.reminderTime;
//   //   final end = habit.endDate ?? DateTime.now();
//   //
//   //   int expected = 0;
//   //   if (habit.frequency == HabitFrequency.daily) {
//   //     expected = end.difference(start).inDays + 1;
//   //   } else if (habit.frequency == HabitFrequency.weekly) {
//   //     expected =
//   //         ((end.difference(start).inDays + 1) / 7).ceil() * (habit.weekDays?.length ?? 1);
//   //   } else if (habit.frequency == HabitFrequency.monthly) {
//   //     expected = (end.year - start.year) * 12 +
//   //         (end.month - start.month) +
//   //         1;
//   //   }
//   //
//   //   if (expected <= 0) return 0;
//   //
//   //   return (habit.doneDates.length / expected).clamp(0, 1);
//   // }
// }