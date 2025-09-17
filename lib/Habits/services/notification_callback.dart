// import 'package:smart_habit_tracker/Habits/repos/habit_repository.dart';
// import 'package:workmanager/workmanager.dart';
// import '../models/habit_log.dart';
// import '../models/habit_model.dart';
// import '../services/hive_service.dart';
// import '../repositories/habit_repository.dart';
// import '../models/habit.dart';
//
//
// const resetTask = "resetHabitsTask";
//
// @pragma('vm:entry-point') // required for background
// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//     if (task == resetTask) {
//       // final hive = HiveService();
//       // await HiveService.init(); // re-init Hive in background
//       // final repo = HabitRepository(hive);
//       final HabitRepository repo = HabitRepository(_habitBox, _habitRecordBox)
//
//       final now = DateTime.now();
//       final habits = repo.getAll();
//
//       for (final habit in habits) {
//         // Skip expired habits
//         if (habit.endDate != null && habit.endDate!.isBefore(now)) {
//           continue;
//         }
//
//         // Fetch current record
//         final box = hive.getRecordsBox();
//         final lastRecord = box.values
//             .where((r) => r.habitId == habit.id)
//             .toList()
//             .cast<HabitRecord>()
//             .fold<HabitRecord?>(null, (prev, r) {
//           if (prev == null) return r;
//           return r.periodStart.isAfter(prev.periodStart) ? r : prev;
//         });
//
//         if (lastRecord != null) {
//           // Mark achieved or missed
//           if (lastRecord.achievedAmount >= habit.targetAmount) {
//             lastRecord.achieved = true;
//           } else {
//             lastRecord.achieved = false;
//             // TODO: here you could also call NotificationService to alert user about missed goal
//           }
//           await lastRecord.save();
//         }
//
//         // Create new record for next period
//         DateTime nextPeriodStart;
//         switch (habit.frequency) {
//           case HabitFrequency.daily:
//             nextPeriodStart = DateTime(now.year, now.month, now.day);
//             break;
//           case HabitFrequency.weekly:
//             nextPeriodStart = DateTime(now.year, now.month, now.day);
//             break;
//           case HabitFrequency.monthly:
//             nextPeriodStart = DateTime(now.year, now.month, 1);
//             break;
//         }
//
//         final newRecord = HabitRecord(
//           id: '${habit.id}_${nextPeriodStart.toIso8601String()}',
//           habitId: habit.id,
//           periodStart: nextPeriodStart,
//           achievedAmount: 0,
//           achieved: false,
//         );
//         await box.put(newRecord.id, newRecord);
//       }
//     }
//     return Future.value(true);
//   });
// }
