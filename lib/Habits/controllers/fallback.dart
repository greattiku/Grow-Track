//
//
//
// Future<void> decrementRecord(HabitRecord record, int target, {int amount = 1}) async {
//   final bool wasAchievedBefore = record.achievedAmount >= target;
//   record.achievedAmount = max(0, record.achievedAmount - amount);
//   final bool isAchievedNow = record.achievedAmount >= target;
//
//   if (wasAchievedBefore && !isAchievedNow) {
//     // This calls finalizeRecord ONLY when the count drops below the target (e.g., 10/10 -> 9/10).
//     await finalizeRecord(record, target, revoke: true);// revoke: true was added to this line at last update made
//     // } else if (!isAchievedNow && !wasAchievedBefore) { // from this line down to before the next else statement, was commented out at last update made
//     //   // Still Not Achieved (e.g., 4/10 -> 3/10). Only save progress.
//     //   record.achieved = false;
//     //   record.streakCount = 0;
//     //   record.points = 0;
//     //   await repo.upsertRecord(record);
//   } else {
//     // Still Achieved (e.g., 11/10 -> 10/10). Only save progress.
//     await repo.upsertRecord(record);
//   }
//
//   habits.refresh();
//   currentRecords[record.habitId] = record;
//   currentRecords.refresh();
// }



// Future<void> incrementRecord(HabitRecord record, int target, {int amount = 1}) async {
//   // 1. Capture the current achievement status BEFORE the increment
//   final bool wasAchievedBefore = record.achievedAmount >= target;
//
//   // 2. Perform the increment and clamp to target
//   record.achievedAmount = min(record.achievedAmount + amount, target);
//
//   // 3. Capture the new achievement status
//   final bool isAchievedNow = record.achievedAmount >= target;
//
//   // --- Logic for Achievement/Point Award ---
//   if (isAchievedNow && !wasAchievedBefore) {
//     // 🏆 CASE: Achievement JUST reached (e.g., from 9/10 to 10/10)
//     await finalizeRecord(record, target);
//   } else if (isAchievedNow && wasAchievedBefore) {
//     // 🛑 CASE: Still Achieved (e.g., 10/10 to 10/10)
//     // Only update the record data, but DO NOT re-award points or re-calculate streak.
//     //await repo.upsertRecord(record); //this line was commented out at last update made
//   } else {
//     // CASE: Still Not Achieved (e.g., 3/10 to 4/10)
//     // The previous logic for unachieved records remains valid here, ensuring no points/streak are set.
//     // record.achieved = false; //starting from here, three lines were commented out at last update made
//     // record.streakCount = 0;
//     // record.points = 0;
//     await repo.upsertRecord(record);
//   }
//
//   // Update local reactive maps
//   // (Moving these outside the conditional block is fine as they should always update)
//   habits.refresh();
//   currentRecords[record.habitId] = record;
//   currentRecords.refresh();
// }


// Future<void> toggleDone(HabitRecord record, bool value) async {
//   if (value) {
//     // ✅ user checked → finalize as achieved
//     record.achievedAmount = 1;
//     // Only call finalizeRecord if it wasn't achieved yet.
//     if (!record.achieved) {
//       await finalizeRecord(record, 1);
//     } else {
//       await repo.upsertRecord(record);
//     }
//   } else {
//     // user unchecked → revoke achievement
//     // Only call finalizeRecord with revoke if it was previously achieved.
//     if (record.achieved) {
//       await finalizeRecord(record, 1, revoke: true);
//     }
//
//     // Reset achievement state regardless of finalizeRecord call
//     record.achieved = false;
//     record.streakCount = 0;
//     record.points = 0;
//     await repo.upsertRecord(record);
//   }
//
//   habits.refresh();
//   currentRecords[record.habitId] = record;
//   currentRecords.refresh();
// }



// Future<void> setRecordAmount(HabitRecord record, int value, int target) async {
//   record.achievedAmount = value.clamp(0, target);
//
//   if (record.achievedAmount >= target) {
//     await finalizeRecord(record, target);
//   } else {
//     record.achieved = false;
//     record.streakCount = 0;
//     record.points = 0;
//     await repo.upsertRecord(record);
//   }
//
//   habits.refresh();
//   currentRecords[record.habitId] = record;
//   currentRecords.refresh();
// }


// Future<void> finalizeRecord(HabitRecord record, int target, {bool revoke = false}) async {
//   final gameController = Get.find<GameController>();
//   final repo = this.repo; // or use your injected repo
//   final gameRepo = GameRepository();
//
//
//
//   // --- DEBUGGING START ---
//   print('Finalizing Record: ${record.habitTitle}');
//   print('Achieved Amount: ${record.achievedAmount}, Target: $target, Revoke flag: $revoke');
//   print('Current Achieved Status: ${record.achieved}, Current Points: ${record.points}');
//   // --- DEBUGGING END ---
//
//   // 🧩 CASE 1: Habit is being revoked or uncompleted
//   // This condition is met if 'revoke' is true OR the achieved amount is now below target.
//   if (revoke || record.achievedAmount < target) {
//
//     // **CRITICAL CHECK FOR DEDUCTION**: Only deduct points and log if it *was* previously achieved.
//     if (record.achieved && record.points > 0) {
//       final int removedPoints = record.points;
//
//       print('*** REVOKE ACTION: Deducting $removedPoints points ***'); // 👈 ADDED DEBUG
//
//       // Reset achievement state
//       record.achieved = false;
//       record.streakCount = 0;
//       record.points = 0;
//
//       await repo.upsertRecord(record);
//       currentRecords[record.habitId] = record;
//       // Assuming this is part of your state management and needs to be called
//       currentRecords.refresh();
//
//       // 🧮 Deduct the points from total
//       gameController.totalPoints.value -= removedPoints;
//
//       // 🧾 Log the deduction
//       final revokeLog = GameLog(
//         id: '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(999999)}',
//         date: DateTime.now(),
//         source: 'habit_revoke:${record.id}',
//         points: -removedPoints, // POINTS ARE NEGATIVE HERE
//         habitTitle: record.habitTitle,
//         iconCode: record.habitIconCode,
//         iconFontFamily: record.habitIconFontFamily,
//       );
//
//       gameController.logs.add(revokeLog);
//       await gameRepo.saveLogs(gameController.logs);
//
//     } else {
//       // If it wasn't achieved, we still need to update the record
//       // with the new achievedAmount (decremented by the user)
//       await repo.upsertRecord(record);
//       currentRecords[record.habitId] = record;
//       currentRecords.refresh();
//     }
//
//     return; // exit early after handling the revoke/uncompletion
//   }
//
//   // 🧩 CASE 2: Habit reached its target (achievement)
//   final bool wasAlreadyAchieved = record.achieved;
//
//   if (!wasAlreadyAchieved && record.achievedAmount >= target) {
//     record.achieved = true;
//
//     // 🔁 Check for streak continuation
//     final last = await repo.getPreviousRecord(record.habitId, record.periodStart);
//     if (last != null && last.achieved) {
//       record.streakCount = last.streakCount + 1;
//     } else {
//       record.streakCount = 1;
//     }
//
//     // 🎯 Calculate points (10 × streak length)
//     record.points = 100 * record.streakCount;
//
//     await repo.upsertRecord(record);
//     currentRecords[record.habitId] = record;
//     currentRecords.refresh();
//
//     // 🏆 Add to GameLog and increase total points
//     await _addGameLog(record, points: record.points); // Await added here
//   } else {
//     // Just update record if no change in achievement status (e.g., increased progress but still below target, or already achieved and just increased amount)
//     await repo.upsertRecord(record);
//     currentRecords[record.habitId] = record;
//     currentRecords.refresh();
//   }
//   // _recalculateTotals();
//   final currentTotal = gameController.totalPoints.value;
//   await gameController.checkForAchievements(gameController.currentStreak, currentTotal);
// }