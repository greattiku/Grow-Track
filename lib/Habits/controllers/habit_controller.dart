import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smart_habit_tracker/Habits/controllers/color_picker_controller.dart';
import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
//import 'package:smart_habit_tracker/Habits/services/habits_notification_service.dart';
import '../models/habit_log.dart';
import '../models/habit_model.dart';
import '../repos/habit_repository.dart';


class HabitController extends GetxController {
  final HabitRepository repo;
  //final HabitsNotificationService notificationService;

  HabitController(this.repo); //this.notificationService);

  // Form controllers
  final titleCtrl = TextEditingController();
  final descriptionCtrl = TextEditingController();
  final measurementCtrl = TextEditingController();
  final targetCtrl = TextEditingController();

  // Reactive form fields
  final frequency = Rx<HabitFrequency>(HabitFrequency.daily);
  final selectedWeekly = <int>[].obs; // 1 = Mon ... 7 = Sun
  final selectedMonthlyDay = Rxn<int>();

  // dates
  final startDate = Rxn<DateTime>();
  final endDate = Rxn<DateTime>();

  // reminder
  final defaultOptions = <DateTime>[
    DateTime(0, 1, 1, 6, 0),   // 06:00 AM
    DateTime(0, 1, 1, 12, 0),  // 12:00 PM
    DateTime(0, 1, 1, 18, 0),  // 06:00 PM
  ];

  final pickedDefault = Rxn<DateTime>(); // stores user-picked default time
  final customTime = Rxn<DateTime>();    // stores custom time
  final reminderMessage = RxnString();

  // Reactive list of habits (so UI can observe changes)
  final habits = <Habit>[].obs;

  // Map to hold current period records for quick UI access: habitId -> HabitRecord?
  final currentRecords = <String, HabitRecord?>{}.obs;

  bool get isValid {
    return titleCtrl.text.trim().isNotEmpty &&
        measurementCtrl.text.trim().isNotEmpty &&
        targetCtrl.text.trim().isNotEmpty &&
        endDate.value != null &&
        (pickedDefault.value != null || customTime.value != null);
  }

  String formatDate(DateTime d) => DateFormat('dd/MM/yy').format(d);

  /// Format DateTime (time portion only) for display as "08:00 AM"
  String formatReminderTime(DateTime dt) {
    return DateFormat.jm().format(dt); // "08:00 AM"
  }

  @override
  void onInit() {
    super.onInit();
    loadHabits();
  }

  /// Load all habits into the reactive list and ensure currentRecords are populated.
  void loadHabits() {
    final loaded = repo.getAllHabits();
    habits.assignAll(loaded);
    for (final h in loaded) {
      // populate or create record for the current period
      final r = getOrCreateRecordForNow(h);
      currentRecords[h.id] = r;
    }
  }

  /// Create a new habit, schedule its notification, and prepare an initial record.
  Future<void> createHabit() async {
    final iconCtrl = Get.find<IconPickerController>();
    final colorCtrl = Get.find<ColorPickerController>();
    final habit = Habit(
      id: UniqueKey().toString(),
      title: titleCtrl.text.trim(),
      description: descriptionCtrl.text.trim().isEmpty ? null : descriptionCtrl.text.trim(),
      iconCode: iconCtrl.selectedIcon.value.codePoint,
      colorValue: colorCtrl.selectedColor.value?.toARGB32(),
      frequency: frequency.value,
      measurement: measurementCtrl.text.trim(),
      targetAmount: int.parse(targetCtrl.text.trim()),
      startDate: startDate.value ?? DateTime.now(),
      endDate: endDate.value,
      reminderTime: pickedDefault.value ??
          customTime.value ??
          defaultOptions.first, // stored as DateTime
      reminderMessage: reminderMessage.value,
      weekDays: selectedWeekly.isEmpty ? null : selectedWeekly.toList(),
      monthlyDay: selectedMonthlyDay.value,
    );

    await repo.addHabit(habit);

    // schedule local notification (still useful while backend push not ready)
    // Schedule notification if reminderTime is set
    // if (habit.reminderTime.isAfter(DateTime.now())) {
    //   await notificationService.scheduleHabitReminder(habit);
    // }

    // update reactive lists
    habits.add(habit);
    final newRecord = await createNewRecordForHabit(habit, DateTime.now());
    currentRecords[habit.id] = newRecord;
  }

  /// Compute periodStart for the habit based on its frequency (simple, robust rules).
  DateTime _computePeriodStart(Habit habit, DateTime now) {
    // Extract hour/minute directly from the saved reminderTime
    final reminder = habit.reminderTime;
    final hour = reminder.hour;
    final minute = reminder.minute;

    if (habit.frequency == HabitFrequency.daily) {
      return DateTime(now.year, now.month, now.day, hour, minute);
    }

    if (habit.frequency == HabitFrequency.weekly && habit.weekDays != null) {
      // For weekly, pick the *next* occurrence of any selected weekday
      // (If user picked multiple, you may need the soonest upcoming one)
      final weekday = habit.weekDays!.first; // you can change logic to loop
      int diff = weekday - now.weekday;
      if (diff < 0) diff += 7;
      final targetDay = now.add(Duration(days: diff));
      return DateTime(targetDay.year, targetDay.month, targetDay.day, hour, minute);
    }

    if (habit.frequency == HabitFrequency.monthly && habit.monthlyDay != null) {
      final day = habit.monthlyDay!;
      final targetDay = DateTime(now.year, now.month, day, hour, minute);
      if (targetDay.isBefore(now)) {
        final nextMonth = DateTime(now.year, now.month + 1, day, hour, minute);
        return nextMonth;
      }
      return targetDay;
    }

    // fallback
    return now;
  }

  /// Return existing record for the current period or create one if none exists.
  HabitRecord getOrCreateRecordForNow(Habit h) {
    final records = repo.recordsForHabit(h.id);
    final now = DateTime.now();
    final periodStart = _computePeriodStart(h, now);

    final match = records.where((r) => r.periodStart == periodStart).toList();
    if (match.isNotEmpty) return match.first;

    // Create and persist new record
    final newRecord = HabitRecord(
      id: '${h.id}_${periodStart.toIso8601String()}',
      habitId: h.id,
      periodStart: periodStart,
      achievedAmount: 0,
      achieved: false,
    );

    // use repository to persist (works whether you use HiveObjects or not)
    repo.upsertRecord(newRecord);
    return newRecord;
  }

  /// Helper to create and persist a new record for habit at a given moment.
  Future<HabitRecord> createNewRecordForHabit(Habit h, DateTime when) async {
    final periodStart = _computePeriodStart(h, when);
    final newRecord = HabitRecord(
      id: '${h.id}_${periodStart.toIso8601String()}',
      habitId: h.id,
      periodStart: periodStart,
      achievedAmount: 0,
      achieved: false,
    );
    await repo.upsertRecord(newRecord);
    return newRecord;
  }

  /// Increment a record by [amount]. Provide the [target] so we can clamp and set achieved.
  Future<void> incrementRecord(HabitRecord record, int target,
      {int amount = 1}) async {
    record.achievedAmount = min(record.achievedAmount + amount, target);
    record.achieved = record.achievedAmount >= target;
    await repo.upsertRecord(record);
    currentRecords[record.habitId] = record;
    // notify UI if needed
    currentRecords.refresh();
  }

  /// Decrement a record by [amount]. Provide the habit [target] so we can update achieved flag.
  Future<void> decrementRecord(HabitRecord record, int target,
      {int amount = 1}) async {
    record.achievedAmount = max(0, record.achievedAmount - amount);
    record.achieved = record.achievedAmount >= target;
    await repo.upsertRecord(record);
    currentRecords[record.habitId] = record;
    currentRecords.refresh();
  }

  /// Replace the record's achievedAmount with [value] (used by the tiny input box).
  /// Value is clamped between 0 and target.
  Future<void> setRecordAmount(HabitRecord record, int value, int target) async {
    final newVal = value.clamp(0, target);
    record.achievedAmount = newVal;
    record.achieved = record.achievedAmount >= target;
    await repo.upsertRecord(record);
    currentRecords[record.habitId] = record;
    currentRecords.refresh();
  }

  /// Percentage progress 0.0 .. 1.0
  double progressPercent(HabitRecord record, int target) {
    if (target <= 0) return 0.0;
    return (record.achievedAmount / target).clamp(0.0, 1.0).toDouble();
  }

  /// Finalize a record when its period ends: make sure achieved flag is set correctly and persist.
  Future<void> finalizeRecord(HabitRecord record, int target) async {
    record.achieved = record.achievedAmount >= target;
    await repo.upsertRecord(record);
  }
}
