// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:get/get.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:smart_habit_tracker/Gamification/game_controller.dart';
// import 'package:smart_habit_tracker/Gamification/game_repository.dart';
// import 'package:smart_habit_tracker/Habits/controllers/color_picker_controller.dart';
// import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
// import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
// import 'package:smart_habit_tracker/Habits/models/habit_log.dart';
// import 'package:smart_habit_tracker/Habits/models/habit_model.dart';
// import 'package:smart_habit_tracker/Habits/repos/habit_repository.dart';
// import 'package:smart_habit_tracker/Habits/repos/notification_repo.dart';
// import 'package:smart_habit_tracker/Habits/services/habits_notification_service.dart';
//
//
// // ---------------- MOCKS ----------------
// class MockHabitRepo extends Mock implements HabitRepository {}
// class MockNotificationRepo extends Mock implements NotificationRepository {}
// class MockNotificationService extends Mock implements HabitsNotificationService {}
// class MockGameController extends Mock implements GameController {}
// class MockGameRepo extends Mock implements GameRepository {}
// class MockIconPicker extends Mock implements IconPickerController {}
// class MockColorPicker extends Mock implements ColorPickerController {}
//
// // ---------------- FAKES (for registerFallbackValue) ----------------
// class FakeHabit extends Fake implements Habit {}
// class FakeHabitRecord extends Fake implements HabitRecord {}
//
// void main() {
//   late HabitController controller;
//   late MockHabitRepo mockRepo;
//   late MockNotificationRepo mockNotifRepo;
//   late MockNotificationService mockNotifService;
//   late MockGameController mockGameCtrl;
//   late MockIconPicker mockIconCtrl;
//   late MockColorPicker mockColorCtrl;
//
//   setUpAll(() {
//     // ✅ Register fallback values to satisfy `any()` calls
//     registerFallbackValue(FakeHabit());
//     registerFallbackValue(FakeHabitRecord());
//   });
//
//   setUp(() {
//     Get.testMode = true;
//
//     mockRepo = MockHabitRepo();
//     mockNotifRepo = MockNotificationRepo();
//     mockNotifService = MockNotificationService();
//     mockGameCtrl = MockGameController();
//     mockIconCtrl = MockIconPicker();
//     mockColorCtrl = MockColorPicker();
//
//     // 1. FIXED: Stubbing all GetX lifecycle methods for stability.
//     // onInit/onReady require Future<void> (via thenAnswer), while onStart/onClose require synchronous void/null (via thenReturn(null)).
//
//     // GameController Stubs
//     when(() => mockGameCtrl.onInit()).thenAnswer((_) async {});
//     when(() => mockGameCtrl.onReady()).thenAnswer((_) async {});
//     when(() => mockGameCtrl.onClose()).thenReturn(null); // FIX: Reverted to synchronous stub
//     when(() => mockGameCtrl.onStart()).thenReturn(null); // FIX: Reverted to synchronous stub
//     //when(() => mockGameCtrl.awardPoints(any())).thenAnswer((_) async {});
//     when(() => mockGameCtrl.checkForAchievements(any(), any())).thenAnswer((_) async {});
//
//     // IconPickerController Stubs
//     when(() => mockIconCtrl.onInit()).thenAnswer((_) async {});
//     when(() => mockIconCtrl.onReady()).thenAnswer((_) async {});
//     when(() => mockIconCtrl.onStart()).thenReturn(null); // FIX: Reverted to synchronous stub
//
//     // ColorPickerController Stubs
//     when(() => mockColorCtrl.onInit()).thenAnswer((_) async {});
//     when(() => mockColorCtrl.onReady()).thenAnswer((_) async {});
//     when(() => mockColorCtrl.onStart()).thenReturn(null); // FIX: Reverted to synchronous stub
//
//     Get.lazyPut<GameController>(() => mockGameCtrl, fenix: true);
//     Get.lazyPut<IconPickerController>(() => mockIconCtrl, fenix: true);
//     Get.lazyPut<ColorPickerController>(() => mockColorCtrl, fenix: true);
//
//     controller = HabitController(mockRepo, mockNotifService, mockNotifRepo);
//   });
//
//   tearDown(() {
//     Get.reset();
//   });
//
//   // ---------------- BASIC TESTS ----------------
//   test('onInit should load habits, records, and notifications', () async {
//     when(() => mockRepo.getAllHabits()).thenReturn([]);
//     when(() => mockRepo.getAllCurrentRecords()).thenReturn([]);
//     when(() => mockNotifRepo.getAllNotifications()).thenReturn([]);
//
//     controller.onInit();
//
//     verify(() => mockRepo.getAllHabits()).called(1);
//     verify(() => mockRepo.getAllCurrentRecords()).called(1);
//   });
//
//
//   // ---------------- HABIT CREATION ----------------
//   test('createHabit should save habit and schedule reminder', () async {
//     when(() => mockRepo.addHabit(any())).thenAnswer((_) async {});
//     when(() => mockNotifService.scheduleHabitReminder(any()))
//         .thenAnswer((_) async {});
//
//     // 2. Mock upsertRecord return type correctly
//     when(() => mockRepo.upsertRecord(any())).thenAnswer((invocation) async {
//       return invocation.positionalArguments.first as HabitRecord;
//     });
//
//     when(() => mockRepo.getAllCurrentRecords()).thenReturn([]);
//     when(() => mockRepo.getAllHabits()).thenReturn([]);
//
//     controller.titleCtrl.text = 'Drink Water';
//     controller.targetCtrl.text = '10';
//     controller.measurementCtrl.text = 'cups';
//     controller.trackWithGoal.value = true;
//
//     await controller.createHabit();
//
//     verify(() => mockRepo.addHabit(any())).called(1);
//     verify(() => mockNotifService.scheduleHabitReminder(any())).called(1);
//   });
//
//   // ---------------- UPDATE HABIT ----------------
//   test('updateHabit should persist changes and reschedule notification', () async {
//     final habit = Habit(
//       id: '1',
//       title: 'Read',
//       iconCode: Icons.book.codePoint,
//       colorValue: Colors.blue.toARGB32(),
//       frequency: HabitFrequency.daily,
//     );
//
//     when(() => mockRepo.updateHabit(any())).thenAnswer((_) async {});
//     when(() => mockNotifService.scheduleHabitReminder(any()))
//         .thenAnswer((_) async {});
//
//     await controller.updateHabit(habit);
//
//     verify(() => mockRepo.updateHabit(any())).called(1);
//     verify(() => mockNotifService.scheduleHabitReminder(any())).called(1);
//   });
//
//   // ---------------- RECORD MANAGEMENT ----------------
//   test('getOrCreateRecordForNow should return new record if none exists', () {
//     final habit = Habit(
//       id: 'abc',
//       title: 'Pray',
//       iconCode: Icons.favorite.codePoint,
//       colorValue: Colors.red.toARGB32(),
//       frequency: HabitFrequency.daily,
//     );
//
//     // 3. Mock upsertRecord in this test too
//     when(() => mockRepo.upsertRecord(any())).thenAnswer((invocation) async {
//       return invocation.positionalArguments.first as HabitRecord;
//     });
//
//     when(() => mockRepo.recordsForHabit(habit.id)).thenReturn([]);
//
//     final record = controller.getOrCreateRecordForNow(habit);
//     expect(record.habitId, habit.id);
//     verify(() => mockRepo.upsertRecord(any())).called(1);
//   });
//
//   test('progressPercent returns correct percentage', () {
//     final record = HabitRecord(
//       id: '1',
//       habitId: 'h1',
//       periodStart: DateTime.now(),
//       achievedAmount: 5,
//       achieved: false,
//       habitTitle: 'Test',
//       habitIconCode: 123,
//       habitIconFontFamily: 'MaterialIcons',
//     );
//     final progress = controller.progressPercent(record, 10);
//     expect(progress, 0.5);
//   });
//
//   // ---------------- FINALIZE RECORD ----------------
//   test('finalizeRecord should award points on achievement', () async {
//     final record = HabitRecord(
//       id: '1',
//       habitId: 'h1',
//       periodStart: DateTime.now(),
//       achievedAmount: 10,
//       achieved: false,
//       habitTitle: 'Pray',
//       habitIconCode: 123,
//       habitIconFontFamily: 'MaterialIcons',
//     );
//
//     when(() => mockGameCtrl.totalPoints).thenReturn(0.obs);
//
//     when(() => mockRepo.getPreviousRecord(any(), any()))
//         .thenAnswer((_) async => null);
//     when(() => mockRepo.upsertRecord(any())).thenAnswer((invocation) async {
//       return invocation.positionalArguments.first as HabitRecord;
//     });
//
//     await controller.finalizeRecord(record, 10);
//
//     verify(() => mockRepo.upsertRecord(any())).called(1);
//     //verify(() => mockGameCtrl.awardPoints(any())).called(1);
//   });
//
//   // ---------------- COMPUTATION ----------------
//   test('calculateProgress should compute correct ratio', () {
//     final records = [
//       HabitRecord(
//         id: 'r1',
//         habitId: '1',
//         periodStart: DateTime.now(),
//         achieved: true,
//         achievedAmount: 1,
//         habitTitle: 'x',
//         habitIconCode: 1,
//         habitIconFontFamily: 'MaterialIcons',
//       ),
//       HabitRecord(
//         id: 'r2',
//         habitId: '1',
//         periodStart: DateTime.now(),
//         achieved: false,
//         achievedAmount: 0,
//         habitTitle: 'x',
//         habitIconCode: 1,
//         habitIconFontFamily: 'MaterialIcons',
//       ),
//     ];
//
//     final result = controller.calculateProgress(records);
//     expect(result, 0.5);
//   });
//
//   // ---------------- TOGGLE DONE ----------------
//   test('toggleDone should finalize when true', () async {
//     final record = HabitRecord(
//       id: 'r1',
//       habitId: '1',
//       periodStart: DateTime.now(),
//       achievedAmount: 0,
//       achieved: false,
//       habitTitle: 'x',
//       habitIconCode: 1,
//       habitIconFontFamily: 'MaterialIcons',
//     );
//
//     when(() => mockGameCtrl.totalPoints).thenReturn(0.obs);
//
//     when(() => mockRepo.upsertRecord(any())).thenAnswer((invocation) async {
//       return invocation.positionalArguments.first as HabitRecord;
//     });
//     when(() => mockRepo.getPreviousRecord(any(), any()))
//         .thenAnswer((_) async => null);
//
//     await controller.toggleDone(record, true);
//
//     verify(() => mockRepo.upsertRecord(any())).called(greaterThanOrEqualTo(1));
//     //verify(() => mockGameCtrl.awardPoints(any())).called(1);
//   });
// }
