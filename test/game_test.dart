// // import 'package:flutter/material.dart';
// // import 'package:flutter_test/flutter_test.dart';
// // import 'package:smart_habit_tracker/Gamification/game_controller.dart';
// // import 'package:smart_habit_tracker/Gamification/game_log.dart';
// // import 'package:smart_habit_tracker/Gamification/daily_claim.dart';
// // import 'package:smart_habit_tracker/Gamification/milestone.dart';
// // import 'package:smart_habit_tracker/Gamification/badges.dart';
// // import 'package:smart_habit_tracker/utils/app_constant.dart';
// // import 'package:smart_habit_tracker/utils/images.dart';
// // import 'dart:math';

// // // 🧱 FAKE REPOSITORY
// // class FakeGameRepository {
// //   DailyClaim? dailyClaim;
// //   List<GameLog> logs = [];
// //   List<GameBadge> badges = [];
// //   List<Milestone> milestones = [];

// //   Future<DailyClaim?> loadDailyClaim() async => dailyClaim;
// //   Future<List<GameLog>> loadLogs() async => logs;
// //   Future<List<GameBadge>> loadBadges() async => badges;
// //   Future<List<Milestone>> loadMilestones() async => milestones;

// //   Future<void> saveDailyClaim(DailyClaim updated) async {
// //     dailyClaim = updated;
// //   }

// //   Future<void> saveLogs(List<GameLog> updated) async {
// //     logs = List.from(updated);
// //   }

// //   Future<void> saveBadges(List<Badge> updated) async {
// //     badges = List.from(updated);
// //   }

// //   Future<void> saveMilestones(List<Milestone> updated) async {
// //     milestones = List.from(updated);
// //   }
// // }

// // void main() {
// //   late GameController controller;
// //   late FakeGameRepository repo;

// //   setUp(() {
// //     repo = FakeGameRepository();
// //     controller = GameController();
// //     // Inject fake repo
// //     controller.onInit();
// //   });

// //   group('1️⃣ Initialization & Repository Loading', () {
// //     test('loads data from repository correctly', () async {
// //       repo.dailyClaim = DailyClaim(consecutiveDays: 2, totalPoints: 100);
// //       repo.logs = [GameLog(id: '1', date: DateTime.now(), points: 10)];
// //       repo.badges = [GameBadge(id: 'b1', requiredStreak: 2)];
// //       repo.milestones = [Milestone(id: 'm1', requiredPoints: 200)];

// //        controller.onInit();

// //       expect(controller.dailyClaim.value?.consecutiveDays, 2);
// //       expect(controller.logs.isNotEmpty, true);
// //       expect(controller.badges.isNotEmpty, true);
// //       expect(controller.milestones.isNotEmpty, true);
// //     });

// //     test('falls back to default badges and milestones when repo returns empty', () async {
// //       repo.badges = [];
// //       repo.milestones = [];

// //        controller.onInit();

// //       expect(controller.badges, isNotEmpty);
// //       expect(controller.milestones, isNotEmpty);
// //     });
// //   });

// //   group('2️⃣ Daily Claim Logic', () {
// //     test('starts new streak on first claim', () async {
// //       await controller.claimDaily();

// //       expect(controller.dailyClaim.value?.consecutiveDays, 1);
// //       expect(controller.logs.isNotEmpty, true);
// //     });

// //     test('throws error if claiming twice same day', () async {
// //       await controller.claimDaily();
// //       expect(() async => await controller.claimDaily(), throwsException);
// //     });

// //     test('increments streak on consecutive day claim', () async {
// //       final yesterday = DateTime.now().subtract(const Duration(days: 1));
// //       controller.dailyClaim.value =
// //           DailyClaim(consecutiveDays: 1, lastClaimedAt: yesterday);
// //       await controller.claimDaily();
// //       expect(controller.dailyClaim.value?.consecutiveDays, 2);
// //     });

// //     test('resets streak after missing a day', () async {
// //       final twoDaysAgo = DateTime.now().subtract(const Duration(days: 2));
// //       controller.dailyClaim.value =
// //           DailyClaim(consecutiveDays: 3, lastClaimedAt: twoDaysAgo);
// //       await controller.claimDaily();
// //       expect(controller.dailyClaim.value?.consecutiveDays, 1);
// //     });
// //   });

// //   group('3️⃣ Streak & Points Calculation', () {
// //     setUp(() {
// //       controller.logs.clear();
// //       final now = DateTime.now();
// //       controller.logs.assignAll([
// //         GameLog(points: 10, date: now),
// //         GameLog(points: 5, date: now.subtract(const Duration(days: 1))),
// //       ]);
// //       controller.totalPoints.value = 15;
// //     });

// //     test('todayPoints calculates correctly', () {
// //       expect(controller.todayPoints, 10);
// //     });

// //     test('yesterdayPoints calculates correctly', () {
// //       expect(controller.yesterdayPoints, 5);
// //     });

// //     test('weeklyPoints sums logs within this week', () {
// //       expect(controller.weeklyPoints, 15);
// //     });

// //     test('weeklyActiveDays counts correctly', () {
// //       expect(controller.weeklyActiveDays, 2);
// //     });

// //     test('daysLeftForPerfectWeek returns correct value', () {
// //       controller.dailyClaim.value = DailyClaim(consecutiveDays: 3);
// //       expect(controller.daysLeftForPerfectWeek, 4);
// //     });
// //   });

// //   group('4️⃣ Achievements (Badges & Milestones)', () {
// //     setUp(() {
// //       controller.badges.assignAll([
// //         GameBadge(id: 'b1', requiredStreak: 2, unlocked: false, iconPath: AppImages.pngGoldCoin)
// //       ]);
// //       controller.milestones.assignAll([
// //         Milestone(
// //             id: 'm1',
// //             requiredPoints: 100,
// //             unlocked: false,
// //             iconPath: AppImages.pngGoldCoin)
// //       ]);
// //       controller.logs.clear();
// //     });

// //     test('unlocks badge when streak meets requirement', () async {
// //       await controller.checkForAchievements(3, 0);
// //       expect(controller.badges.first.unlocked, true);
// //     });

// //     test('unlocks milestone when points meet requirement', () async {
// //       await controller.checkForAchievements(0, 200);
// //       expect(controller.milestones.first.unlocked, true);
// //     });

// //     test('does not unlock already unlocked achievements again', () async {
// //       controller.badges.first.unlocked = true;
// //       await controller.checkForAchievements(10, 1000);
// //       // should remain true but not double count logs
// //       expect(controller.logs.length, 0);
// //     });
// //   });

// //   group('5️⃣ Helper & Utility Methods', () {
// //     test('_generateId() returns unique IDs', () {
// //       final id1 = controller._generateId();
// //       final id2 = controller._generateId();
// //       expect(id1, isNot(id2));
// //     });

// //     test('hasClaimedToday returns true if claimed today', () {
// //       controller.dailyClaim.value = DailyClaim(lastClaimedAt: DateTime.now());
// //       expect(controller.hasClaimedToday, true);
// //     });

// //     test('weekChecked() returns correct list size (7)', () {
// //       controller.logs.assignAll([
// //         GameLog(source: 'daily_claim', date: DateTime.now()),
// //       ]);
// //       final week = controller.weekChecked();
// //       expect(week.length, 7);
// //       expect(week.contains(true), true);
// //     });
// //   });

// //   group('6️⃣ Habit Points Logic', () {
// //     setUp(() {
// //       final now = DateTime.now();
// //       controller.logs.assignAll([
// //         GameLog(points: 10, source: 'habit_run', date: now),
// //         GameLog(points: 5, source: 'habit_study', date: now.subtract(const Duration(days: 1))),
// //         GameLog(points: 20, source: 'daily_claim', date: now),
// //       ]);
// //     });

// //     test('totalHabitPoints only counts habit logs', () {
// //       expect(controller.totalHabitPoints, 15);
// //     });

// //     test('weeklyHabitPoints counts only this week’s habit logs', () {
// //       expect(controller.weeklyHabitPoints, 15);
// //     });

// //     test('dailyHabitPoints counts today’s habit logs', () {
// //       expect(controller.dailyHabitPoints, 10);
// //     });
// //   });

// //   group('7️⃣ Integration-like Cases', () {
// //     test('7-day streak unlocks weekly badge', () async {
// //       controller.badges.assignAll([
// //         GameBadge(id: 'bWeek', requiredStreak: 7, unlocked: false, iconPath: AppImages.pngGoldCoin)
// //       ]);

// //       await controller.checkForAchievements(7, 0);
// //       expect(controller.badges.first.unlocked, true);
// //     });

// //     test('accumulated points unlock milestone', () async {
// //       controller.milestones.assignAll([
// //         Milestone(id: 'm100', requiredPoints: 100, unlocked: false)
// //       ]);
// //       await controller.checkForAchievements(0, 150);
// //       expect(controller.milestones.first.unlocked, true);
// //     });

// //     test('missing a day resets streak', () async {
// //       final twoDaysAgo = DateTime.now().subtract(const Duration(days: 2));
// //       controller.dailyClaim.value =
// //           DailyClaim(consecutiveDays: 5, lastClaimedAt: twoDaysAgo);
// //       await controller.claimDaily();
// //       expect(controller.dailyClaim.value?.consecutiveDays, 1);
// //     });
// //   });
// // }



// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:smart_habit_tracker/Gamification/game_controller.dart';
// import 'package:smart_habit_tracker/Gamification/game_log.dart';
// import 'package:smart_habit_tracker/Gamification/daily_claim.dart';
// import 'package:smart_habit_tracker/Gamification/milestone.dart';
// import 'package:smart_habit_tracker/Gamification/badges.dart';
// import 'package:smart_habit_tracker/utils/app_constant.dart';
// import 'package:smart_habit_tracker/utils/images.dart';
// import 'package:get/get.dart';
// import 'dart:io';
// import 'package:hive/hive.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:smart_habit_tracker/Gamification/game_controller.dart';
// import 'package:smart_habit_tracker/Gamification/game_repository.dart';


// // 🧱 FAKE REPOSITORY
// class FakeGameRepository {
//   DailyClaim? dailyClaim;
//   List<GameLog> logs = [];
//   List<GameBadge> badges = [];
//   List<Milestone> milestones = [];

//   Future<DailyClaim?> loadDailyClaim() async => dailyClaim;
//   Future<List<GameLog>> loadLogs() async => logs;
//   Future<List<GameBadge>> loadBadges() async => badges;
//   Future<List<Milestone>> loadMilestones() async => milestones;

//   Future<void> saveDailyClaim(DailyClaim updated) async {
//     dailyClaim = updated;
//   }

//   Future<void> saveLogs(List<GameLog> updated) async {
//     logs = List.from(updated);
//   }

//   Future<void> saveBadges(List<GameBadge> updated) async {
//     badges = List.from(updated);
//   }

//   Future<void> saveMilestones(List<Milestone> updated) async {
//     milestones = List.from(updated);
//   }
// }

// // void main() {
// //   late GameController controller;
// //   late FakeGameRepository repo;

// //   setUp(() {
// //     repo = FakeGameRepository();
// //     controller = GameController();
// //     // ✅ onInit is synchronous, no await needed
// //     controller.onInit();
    
// //   });



// void main() async {
//   TestWidgetsFlutterBinding.ensureInitialized();

//   // 👇 Initialize Hive for tests
//   final dir = Directory.current.path + '/test_hive_boxes';
//   Hive.init(dir);

//   // Optional: clear old test data before each test
//   setUp(() async {
//     final directory = Directory(dir);
//     if (directory.existsSync()) {
//       directory.deleteSync(recursive: true);
//     }
//     Hive.init(dir);
//   });


//   late GameController controller;
//   late FakeGameRepository repo;

//   setUp(() {
//     repo = FakeGameRepository();
//     controller = GameController();
//     // ✅ onInit is synchronous, no await needed
//     controller.onInit();
    
//   });



//   // ✅ Now you can write your tests below
//   test('GameController initializes correctly', () async {
//     final controller = GameController();
//      controller.onInit();

//     expect(controller.totalPoints.value, isA<int>());
//   });



//   // ----------------------------------------------------------
//   group('1️⃣ Initialization & Repository Loading', () {
//     // test('loads data from repository correctly', () {
//     //   repo.dailyClaim = DailyClaim(consecutiveDays: 2, totalPoints: 100);
//     //   repo.logs = [GameLog(id: '1', date: DateTime.now(), points: 10)];
//     //   repo.badges = [GameBadge(id: 'b1', requiredStreak: 2)];
//     //   repo.milestones = [Milestone(id: 'm1', requiredPoints: 200)];

//     //   controller.onInit();

//     //   expect(controller.dailyClaim.value?.consecutiveDays, 2);
//     //   expect(controller.logs.isNotEmpty, true);
//     //   expect(controller.badges.isNotEmpty, true);
//     //   expect(controller.milestones.isNotEmpty, true);
//     // });

// //     test('loads data from repository correctly', () async {
// //   repo.dailyClaim = DailyClaim(consecutiveDays: 2, totalPoints: 100);
// //   repo.logs = [GameLog(id: '1', date: DateTime.now(), points: 10)];
// //   repo.badges = [GameBadge(id: 'b1', requiredStreak: 2)];
// //   repo.milestones = [Milestone(id: 'm1', requiredPoints: 200)];

// //   await controller.onInit(); // ✅ wait for loading
  

// //   expect(controller.dailyClaim.value?.consecutiveDays, 2);
// //   expect(controller.logs.isNotEmpty, true);
// //   expect(controller.badges.isNotEmpty, true);
// //   expect(controller.milestones.isNotEmpty, true);
// // });

// test('loads data from repository correctly', () async {
//   final repo = FakeGameRepository(); // ✅ use the fake one
//   repo.dailyClaim = DailyClaim(consecutiveDays: 2, totalPoints: 100);
//   repo.logs = [GameLog(id: '1', date: DateTime.now(), points: 10)];
//   repo.badges = [GameBadge(id: 'b1', requiredStreak: 2)];
//   repo.milestones = [Milestone(id: 'm1', requiredPoints: 200)];

//   final controller = GameController(repo: repo); // ✅ inject repo
//   await controller.onInit();

//   expect(controller.dailyClaim.value?.consecutiveDays, 2);
//   expect(controller.logs.isNotEmpty, true);
//   expect(controller.badges.isNotEmpty, true);
//   expect(controller.milestones.isNotEmpty, true);
// });



//     test('falls back to default badges and milestones when repo returns empty', () {
//       repo.badges = [];
//       repo.milestones = [];

//       controller.onInit();

//       expect(controller.badges, isNotEmpty);
//       expect(controller.milestones, isNotEmpty);
//     });
//   });

//   // ----------------------------------------------------------
//   group('2️⃣ Daily Claim Logic', () {
//     test('starts new streak on first claim', () async {
//       await controller.claimDaily();
//       expect(controller.dailyClaim.value?.consecutiveDays, 1);
//       expect(controller.logs.isNotEmpty, true);
//     });

//     test('throws error if claiming twice same day', () async {
//       await controller.claimDaily();
//       expect(() async => await controller.claimDaily(), throwsException);
//     });

//     test('increments streak on consecutive day claim', () async {
//       final yesterday = DateTime.now().subtract(const Duration(days: 1));
//       controller.dailyClaim.value =
//           DailyClaim(consecutiveDays: 1, lastClaimedAt: yesterday);
//       await controller.claimDaily();
//       expect(controller.dailyClaim.value?.consecutiveDays, 2);
//     });

//     test('resets streak after missing a day', () async {
//       final twoDaysAgo = DateTime.now().subtract(const Duration(days: 2));
//       controller.dailyClaim.value =
//           DailyClaim(consecutiveDays: 3, lastClaimedAt: twoDaysAgo);
//       await controller.claimDaily();
//       expect(controller.dailyClaim.value?.consecutiveDays, 1);
//     });
//   });

//   // ----------------------------------------------------------
//   group('3️⃣ Streak & Points Calculation', () {
//     setUp(() {
//       controller.logs.clear();
//       final now = DateTime.now();
//       controller.logs.assignAll([
//         GameLog(points: 10, date: now),
//         GameLog(points: 5, date: now.subtract(const Duration(days: 1))),
//       ]);
//       controller.totalPoints.value = 15;
//     });

//     test('todayPoints calculates correctly', () {
//       expect(controller.todayPoints, 10);
//     });

//     test('yesterdayPoints calculates correctly', () {
//       expect(controller.yesterdayPoints, 5);
//     });

//     test('weeklyPoints sums logs within this week', () {
//       expect(controller.weeklyPoints, 15);
//     });

//     test('weeklyActiveDays counts correctly', () {
//       expect(controller.weeklyActiveDays, 2);
//     });

//     test('daysLeftForPerfectWeek returns correct value', () {
//       controller.dailyClaim.value = DailyClaim(consecutiveDays: 3);
//       expect(controller.daysLeftForPerfectWeek, 4);
//     });
//   });

//   // ----------------------------------------------------------
//   group('4️⃣ Achievements (Badges & Milestones)', () {
//     setUp(() {
//       controller.badges.assignAll([
//         GameBadge(id: 'b1', requiredStreak: 2, unlocked: false, iconPath: AppImages.pngGoldCoin)
//       ]);
//       controller.milestones.assignAll([
//         Milestone(id: 'm1', requiredPoints: 100, unlocked: false, iconPath: AppImages.pngGoldCoin)
//       ]);
//       controller.logs.clear();
//     });

//     test('unlocks badge when streak meets requirement', () async {
//       await controller.checkForAchievements(3, 0);
//       expect(controller.badges.first.unlocked, true);
//     });

//     test('unlocks milestone when points meet requirement', () async {
//       await controller.checkForAchievements(0, 200);
//       expect(controller.milestones.first.unlocked, true);
//     });

//     test('does not unlock already unlocked achievements again', () async {
//       controller.badges.first.unlocked = true;
//       await controller.checkForAchievements(10, 1000);
//       expect(controller.logs.length, 0);
//     });
//   });

//   // ----------------------------------------------------------
//   group('5️⃣ Helper & Utility Methods', () {
//     // test('_generateId() returns unique IDs', () {
//     //   final id1 = controller._generateId(); // 👈 rename to public helper if private
//     //   final id2 = controller._generateId();
//     //   expect(id1, isNot(id2));
//     // });

//     test('hasClaimedToday returns true if claimed today', () {
//       controller.dailyClaim.value = DailyClaim(lastClaimedAt: DateTime.now());
//       expect(controller.hasClaimedToday, true);
//     });

//     test('weekChecked() returns correct list size (7)', () {
//       controller.logs.assignAll([
//         GameLog(source: 'daily_claim', date: DateTime.now()),
//       ]);
//       final week = controller.weekChecked();
//       expect(week.length, 7);
//       expect(week.contains(true), true);
//     });
//   });

//   // ----------------------------------------------------------
//   group('6️⃣ Habit Points Logic', () {
//     setUp(() {
//       final now = DateTime.now();
//       controller.logs.assignAll([
//         GameLog(points: 10, source: 'habit_run', date: now),
//         GameLog(points: 5, source: 'habit_study', date: now.subtract(const Duration(days: 1))),
//         GameLog(points: 20, source: 'daily_claim', date: now),
//       ]);
//     });

//     test('totalHabitPoints only counts habit logs', () {
//       expect(controller.totalHabitPoints, 15);
//     });

//     test('weeklyHabitPoints counts only this week’s habit logs', () {
//       expect(controller.weeklyHabitPoints, 15);
//     });

//     test('dailyHabitPoints counts today’s habit logs', () {
//       expect(controller.dailyHabitPoints, 10);
//     });
//   });

//   // ----------------------------------------------------------
//   group('7️⃣ Integration-like Cases', () {
//     test('7-day streak unlocks weekly badge', () async {
//       controller.badges.assignAll([
//         GameBadge(id: 'bWeek', requiredStreak: 7, unlocked: false, iconPath: AppImages.pngGoldCoin)
//       ]);

//       await controller.checkForAchievements(7, 0);
//       expect(controller.badges.first.unlocked, true);
//     });

//     test('accumulated points unlock milestone', () async {
//       controller.milestones.assignAll([
//         Milestone(id: 'm100', requiredPoints: 100, unlocked: false)
//       ]);
//       await controller.checkForAchievements(0, 150);
//       expect(controller.milestones.first.unlocked, true);
//     });

//     test('missing a day resets streak', () async {
//       final twoDaysAgo = DateTime.now().subtract(const Duration(days: 2));
//       controller.dailyClaim.value =
//           DailyClaim(consecutiveDays: 5, lastClaimedAt: twoDaysAgo);
//       await controller.claimDaily();
//       expect(controller.dailyClaim.value?.consecutiveDays, 1);
//     });
//   });
// }
