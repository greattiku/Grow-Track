import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive/hive.dart';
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

  final _debounceTimers = <String, Timer>{};

  final trackWithGoal = false.obs;

  // Form controllers
  final titleCtrl = TextEditingController();
  final descriptionCtrl = TextEditingController();
  final measurementCtrl = TextEditingController();
  final targetCtrl = TextEditingController();
  final reminderMessageCtrl = TextEditingController();

  final inputTargetAmountCtrl = <String, TextEditingController>{}.obs;

  //final inputTargetAmountCtrl = <String, TextEditingController>{}.obs;

  // Reactive form fields
  final frequency = HabitFrequency.daily.obs;
  //final frequency = Rx<HabitFrequency>(HabitFrequency.daily).obs;
  // Weekly (checkboxes) → weekdays (1 = Mon, 7 = Sun)
  final selectedWeekly = <int>[].obs; // 1 = Mon ... 7 = Sun
  // Monthly (day of the month, e.g. 15)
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
  //final reminderMessage = RxnString();

  // Reactive list of habits (so UI can observe changes)
  final habits = <Habit>[].obs;

  // Map to hold current period records for quick UI access: habitId -> HabitRecord?
  final currentRecords = <String, HabitRecord>{}.obs;

  //Derived lists
  List<Habit> get habitsWithGoal =>
      habits.where((h) => h.measurement != null && h.targetAmount != null).toList();

  List<Habit> get habitsWithoutGoal =>
      habits.where((h) => h.measurement == null && h.targetAmount == null).toList();

  Habit? findHabit(String habitId) =>
      habits.where((h) => h.id == habitId).cast<Habit?>().firstOrNull;

  List<Habit> get dailyHabits =>
      habits.where((h) => h.frequency == HabitFrequency.daily).toList();

  List<Habit> get weeklyHabits =>
      habits.where((h) => h.frequency == HabitFrequency.weekly).toList();

  List<Habit> get monthlyHabits =>
      habits.where((h) => h.frequency == HabitFrequency.monthly).toList();

  // Map to hold current period records for quick UI access: habitId -> HabitRecord?
  //final currentRecords = <String, HabitRecord?>{}.obs;

  // Error messages
  final titleError = RxnString();
  final frequencyError = RxnString();
  final measurementError = RxnString();
  final targetError = RxnString();
  final startDateError = RxnString();
  final endDateError = RxnString();
  final reminderTimeError = RxnString();



  // bool get isValid {
  //   return titleCtrl.text.trim().isNotEmpty &&
  //       measurementCtrl.text.trim().isNotEmpty &&
  //       targetCtrl.text.trim().isNotEmpty &&
  //       endDate.value != null &&
  //       (pickedDefault.value != null || customTime.value != null);
  // }

  String formatDate(DateTime d) => DateFormat('dd/MM/yy').format(d);

  /// Format DateTime (time portion only) for display as "08:00 AM"
  String formatReminderTime(DateTime dt) {
    return DateFormat.jm().format(dt); // "08:00 AM"
  }

  @override
  void onInit() {
    super.onInit();
    loadHabits();
    loadRecords();
  }

  Future<void> loadRecords() async{
    final records = repo.getAllCurrentRecords();
    currentRecords.assignAll({
      for (var record in records) record.habitId: record,
    });
  }


  void ensureInputController(Habit habit, [HabitRecord? record]) {
    inputTargetAmountCtrl.putIfAbsent(
      habit.id,
          () => TextEditingController(
        text: (record?.achievedAmount ?? 0).toString(),
      ),
    );
  }

  TextEditingController getInputController(Habit habit, [HabitRecord? record]) {
    return inputTargetAmountCtrl.putIfAbsent(
      habit.id,
          () => TextEditingController(
        text: (record?.achievedAmount ?? 0).toString(),
      ),
    );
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
    for (final h in habits) {
      final record = currentRecords[h.id];
      getInputController(h, record);
    }
  }

  // void loadHabits() async{
  //   final loaded = repo.getAllHabits();
  //   habits.assignAll(loaded);
  //   for (final h in loaded) {
  //
  //     final existing = repo.getCurrentRecordForHabit(h.id, DateTime.now());
  //     if (existing != null) {
  //       currentRecords[h.id] = await existing;
  //     } else {
  //       final newRecord = getOrCreateRecordForNow(h);
  //       currentRecords[h.id] = newRecord;
  //     }
  //   }
  //   for (final h in habits) {
  //     final record = currentRecords[h.id];
  //     //getInputController(h, record);
  //   }
  // }

  void setFrequency(HabitFrequency value) {
    frequency.value = value;

    // Reset extras depending on frequency
    if (value == HabitFrequency.weekly) {
      selectedWeekly.clear();
    } else if (value == HabitFrequency.monthly) {
      selectedMonthlyDay.value = null;
    }
  }

  bool validateForm() {
    bool valid = true;

    titleError.value = titleCtrl.text.trim().isEmpty ? "Title is required" : null;
    if (trackWithGoal.value) {
      measurementError.value = measurementCtrl.text.trim().isEmpty ? "Measurement unit is required" : null;
      targetError.value = targetCtrl.text.trim().isEmpty ? "Target amount is required" : null;
    } else {
      measurementError.value = null;
      targetError.value = null;
    }
    // measurementError.value = measurementCtrl.text.trim().isEmpty ? "Measurement unit is required" : null;
    // targetError.value = targetCtrl.text.trim().isEmpty ? "Target amount is required" : null;
    startDateError.value = startDate.value == null ? "Start date is required" : null;
    endDateError.value = endDate.value == null ? "End date is required" : null;
    reminderTimeError.value = (pickedDefault.value == null && customTime.value == null) ? "Reminder time is required" : null;

    // Frequency is a reactive enum; you can validate if weekly/monthly selections exist
    if (frequency.value == HabitFrequency.weekly && selectedWeekly.isEmpty) {
      frequencyError.value = "Select at least one weekday";
      valid = false;
    } else if (frequency.value == HabitFrequency.monthly && selectedMonthlyDay.value == null) {
      frequencyError.value = "Select a day of the month";
      valid = false;
    } else {
      frequencyError.value = null;
    }

    if (titleError.value != null ||
        measurementError.value != null ||
        targetError.value != null ||
        startDateError.value != null ||
        endDateError.value != null ||
        reminderTimeError.value != null) {
      valid = false;
    }

    return valid;
  }

  /// Create a new habit, schedule its notification, and prepare an initial record.
  Future<void> createHabit() async {
    // Decide what to save based on frequency
    List<int>? weekDays;
    int? monthlyDay;
    switch (frequency.value) {
      case HabitFrequency.daily:
        weekDays = [1, 2, 3, 4, 5, 6, 7]; // all days
        break;

      case HabitFrequency.weekly:
        weekDays = selectedWeekly.toList(); // chosen days
        break;

      case HabitFrequency.monthly:
        monthlyDay = selectedMonthlyDay.value;
        break;
    }
    final iconCtrl = Get.find<IconPickerController>();
    final colorCtrl = Get.find<ColorPickerController>();
    final habit = Habit(
      id: UniqueKey().toString(),
      title: titleCtrl.text.trim(),
      description: descriptionCtrl.text.trim().isEmpty ? null : descriptionCtrl.text.trim(),
      iconCode: iconCtrl.selectedIcon.value.codePoint,
      colorValue: colorCtrl.selectedColor.value?.toARGB32(),
      frequency: frequency.value,
      measurement: trackWithGoal.value ? measurementCtrl.text.trim() : null,
      targetAmount: trackWithGoal.value ? int.parse(targetCtrl.text.trim()) : null,
      // measurement: measurementCtrl.text.trim(),
      // targetAmount: int.parse(targetCtrl.text.trim()),
      startDate: startDate.value ?? DateTime.now(),
      endDate: endDate.value,
      reminderTime: pickedDefault.value ??
          customTime.value ??
          defaultOptions.first, // stored as DateTime
      reminderMessage: reminderMessageCtrl.text.trim().isEmpty? null: reminderMessageCtrl.text.trim(),
      weekDays: weekDays,
      monthlyDay: monthlyDay,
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
    final box = await Hive.openBox('habitBox');
    final box2 = await Hive.openBox('habitRecordBox');
    print("📦 Hive habits count: ${box.length}");
    print("📦 Hive habits: ${box.values.toList()}");
    print("📦 Hive habits count: ${box2.length}");
    print("📦 Hive habits: ${box2.values.toList()}");
  }

  /// Clear all form fields and reset to default values
  // void clearForm() {
  //   // Clear text controllers
  //   titleCtrl.clear();
  //   descriptionCtrl.clear();
  //   measurementCtrl.clear();
  //   targetCtrl.clear();
  //   reminderMessageCtrl.clear();
  //
  //   // Reset reactive form fields
  //   frequency.value = HabitFrequency.daily;
  //   selectedWeekly.clear();
  //   selectedMonthlyDay.value = null;
  //
  //   // Clear dates
  //   startDate.value = null;
  //   endDate.value = null;
  //
  //   // Clear reminder times
  //   pickedDefault.value = null;
  //   customTime.value = null;
  //
  //   // Clear error messages
  //   titleError.value = null;
  //   frequencyError.value = null;
  //   measurementError.value = null;
  //   targetError.value = null;
  //   startDateError.value = null;
  //   endDateError.value = null;
  //   reminderTimeError.value = null;
  //
  //   // Reset icon and color controllers to defaults
  //   try {
  //     final iconCtrl = Get.find<IconPickerController>();
  //     final colorCtrl = Get.find<ColorPickerController>();
  //
  //     // Reset to default icon
  //     iconCtrl.selectedIcon.value = Icons.calendar_today; //preferred default
  //     // Reset to default color
  //     colorCtrl.selectedColor.value = const Color(0xFFDAD992); //preferred default
  //   } catch (e) {
  //     // Handle case where controllers might not be initialized
  //     print('Error resetting icon/color controllers: $e');
  //   }
  // }

  void clearForm() {
    // Clear text controllers
    titleCtrl.clear();
    descriptionCtrl.clear();
    reminderMessageCtrl.clear();

    // Reset reactive form fields
    frequency.value = HabitFrequency.daily;
    selectedWeekly.clear();
    selectedMonthlyDay.value = null;

    // Clear dates
    startDate.value = null;
    endDate.value = null;

    // Clear reminder times
    pickedDefault.value = null;
    customTime.value = null;

    // ✅ Reset "track with goal" only if it was enabled
    if (trackWithGoal.value) {
      trackWithGoal.value = false;
      measurementCtrl.clear();
      targetCtrl.clear();
    }

    // Clear error messages
    titleError.value = null;
    frequencyError.value = null;
    measurementError.value = null;
    targetError.value = null;
    startDateError.value = null;
    endDateError.value = null;
    reminderTimeError.value = null;

    // Reset icon and color controllers to defaults
    try {
      final iconCtrl = Get.find<IconPickerController>();
      final colorCtrl = Get.find<ColorPickerController>();

      iconCtrl.selectedIcon.value = Icons.calendar_today; // preferred default
      colorCtrl.selectedColor.value = const Color(0xFFDAD992); // preferred default
    } catch (e) {
      print('Error resetting icon/color controllers: $e');
    }
  }

  void loadHabitForEdit(Habit habit) {
    titleCtrl.text = habit.title;
    descriptionCtrl.text = habit.description ?? '';
    //handle measurement & target optional
    if (habit.measurement != null && habit.targetAmount != null) {
      trackWithGoal.value = true; // turn the switch ON
      measurementCtrl.text = habit.measurement!;
      targetCtrl.text = habit.targetAmount!.toString();
    } else {
      trackWithGoal.value = false; // turn the switch OFF
      measurementCtrl.clear();
      targetCtrl.clear();
    }
    // measurementCtrl.text = habit.measurement!;
    // targetCtrl.text = habit.targetAmount!.toString();
    reminderMessageCtrl.text = habit.reminderMessage ?? '';


    frequency.value = habit.frequency;
    if (habit.frequency == HabitFrequency.weekly && habit.weekDays != null) {
      selectedWeekly.assignAll(habit.weekDays!);
    } else if (habit.frequency == HabitFrequency.monthly && habit.monthlyDay != null) {
      selectedMonthlyDay.value = habit.monthlyDay;
    }

    startDate.value = habit.startDate;
    endDate.value = habit.endDate;

    // Reminder time
    if (defaultOptions.any((d) =>
    d.hour == habit.reminderTime.hour &&
        d.minute == habit.reminderTime.minute)) {
      pickedDefault.value = habit.reminderTime;
      customTime.value = null;
    } else {
      customTime.value = habit.reminderTime;
      pickedDefault.value = null;
    }

    final iconCtrl = Get.find<IconPickerController>();
    final colorCtrl = Get.find<ColorPickerController>();

    iconCtrl.selectedIcon.value = habit.iconCode != null
        ? IconData(habit.iconCode!, fontFamily: 'MaterialIcons')
        : IconData(habit.iconCode!, fontFamily: 'MaterialIcons'); // fallback default

    colorCtrl.selectedColor.value = habit.colorValue != null
        ? Color(habit.colorValue!)
        : Color(habit.colorValue!); // fallback default

    //iconCtrl.selectedIcon.value = IconData(habit.iconCode!, fontFamily: 'MaterialIcons');
    //colorCtrl.selectedColor.value = Color(habit.colorValue ?? 0xFF2196F3);
  }

  /// Update an existing habit
  Future<void> updateHabit(Habit habit) async {
    final iconCtrl = Get.find<IconPickerController>();
    final colorCtrl = Get.find<ColorPickerController>();

    // Update habit fields with values from the form controllers
    final updatedHabit = Habit(
      id: habit.id, // Keep the same id
      title: titleCtrl.text.trim(),
      description: descriptionCtrl.text.trim().isEmpty ? null : descriptionCtrl.text.trim(),
      iconCode: iconCtrl.selectedIcon.value.codePoint,
      colorValue: colorCtrl.selectedColor.value?.toARGB32(),
      frequency: frequency.value,
      measurement: trackWithGoal.value ? measurementCtrl.text.trim() : null,
      targetAmount: trackWithGoal.value ? int.tryParse(targetCtrl.text.trim()) : null,
      // measurement: measurementCtrl.text.trim(),
      // targetAmount: int.parse(targetCtrl.text.trim()),
      startDate: startDate.value ?? habit.startDate,
      endDate: endDate.value ?? habit.endDate,
      reminderTime: pickedDefault.value ?? customTime.value ?? habit.reminderTime,
      reminderMessage: reminderMessageCtrl.text.trim().isEmpty
          ? null
          : reminderMessageCtrl.text.trim(),
      weekDays: frequency.value == HabitFrequency.weekly ? selectedWeekly.toList() : habit.weekDays,
      monthlyDay: frequency.value == HabitFrequency.monthly ? selectedMonthlyDay.value : habit.monthlyDay,
    );

    // Persist updated habit in repository
    await repo.updateHabit(updatedHabit); // <-- make sure your repo has an updateHabit method

    // Update reactive list
    final index = habits.indexWhere((h) => h.id == habit.id);
    if (index != -1) {
      habits[index] = updatedHabit;
    }

    // Optionally update current period record if needed
    final currentRecord = currentRecords[habit.id];
    if (currentRecord != null) {
      currentRecords[habit.id] = currentRecord;
      currentRecords.refresh();
    }

    // Optionally, reschedule notifications if reminder time changed
    // await notificationService.scheduleHabitReminder(updatedHabit);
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

    // compute the intended start for *this* period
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
  Future<void> incrementRecord(HabitRecord record, int target, {int amount = 1}) async {
    record.achievedAmount = min(record.achievedAmount + amount, target);

    if (record.achievedAmount >= target) {
      // Reached the target, finalize streak
      await finalizeRecord(record, target);
    } else {
      record.achieved = false;
      record.streakCount = 0; // reset if target not met
      record.points = 0;
      await repo.upsertRecord(record);
    }

    // Update local reactive maps
    habits.refresh();
    currentRecords[record.habitId] = record;
    currentRecords.refresh();
  }

  /// Decrement a record by [amount]. Provide the habit [target] so we can update achieved flag.
  Future<void> decrementRecord(HabitRecord record, int target, {int amount = 1}) async {
    record.achievedAmount = max(0, record.achievedAmount - amount);

    if (record.achievedAmount >= target) {
      // Still at or above target → finalize streak
      await finalizeRecord(record, target);
    } else {
      record.achieved = false;
      record.streakCount = 0;
      record.points = 0;
      await repo.upsertRecord(record);
    }

    habits.refresh();
    currentRecords[record.habitId] = record;
    currentRecords.refresh();
  }

  Future<void> toggleDone(HabitRecord record, bool value) async {
    if (value) {
      // ✅ user checked → finalize as achieved
      record.achievedAmount = 1;
      await finalizeRecord(record, 1);
    } else {
      //user unchecked → revoke achievement
      await finalizeRecord(record, 1, revoke: true);
      record.achieved = false;
      record.streakCount = 0;
      record.points = 0;
      await repo.upsertRecord(record);
    }

    habits.refresh();
    currentRecords[record.habitId] = record;
    currentRecords.refresh();
  }


  /// Replace the record's achievedAmount with [value] (used by the tiny input box).
  /// Value is clamped between 0 and target.
  Future<void> setRecordAmount(HabitRecord record, int value, int target) async {
    record.achievedAmount = value.clamp(0, target);

    if (record.achievedAmount >= target) {
      await finalizeRecord(record, target);
    } else {
      record.achieved = false;
      record.streakCount = 0;
      record.points = 0;
      await repo.upsertRecord(record);
    }

    habits.refresh();
    currentRecords[record.habitId] = record;
    currentRecords.refresh();
  }

  void setRecordAmountDebounced(HabitRecord record, int value, int target) {
    final key = record.id;

    // ✅ update UI immediately (no DB yet)
    record.achievedAmount = value.clamp(0, target);
    record.achieved = record.achievedAmount >= target;
    habits.refresh();
    currentRecords[record.habitId] = record;
    currentRecords.refresh();

    // cancel any active timer for this record
    if (_debounceTimers[key]?.isActive ?? false) {
      _debounceTimers[key]!.cancel();
    }

    // schedule DB update after pause
    _debounceTimers[key] = Timer(const Duration(milliseconds: 500), () async {
      await setRecordAmount(record, value, target);
    });
  }

  /// Percentage progress 0.0 .. 1.0
  double progressPercent(HabitRecord record, int target) {
    if (target <= 0) return 0.0;
    return (record.achievedAmount / target).clamp(0.0, 1.0).toDouble();
  }

  double calculateProgress(List<HabitRecord> records) {
    if (records.isEmpty) return 0;
    final achieved = records.where((r) => r.achieved).length;
    return achieved / records.length;
  }

  /// Returns progress history for a given frequency (daily/weekly/monthly)
  Map<String, List<double>> getProgressHistory(HabitFrequency frequency) {
    final habitsForFreq = habits.where((h) => h.frequency == frequency).toList();

    final Map<String, List<double>> data = {};

    for (var habit in habitsForFreq) {
      // All records of this habit, sorted by start date
      final records = currentRecords.values
          .where((r) => r.habitId == habit.id)
          .toList()
        ..sort((a, b) => a.periodStart.compareTo(b.periodStart));

      // Convert each record into a percentage
      final List<double> percentages = records.map((r) {
        final progress = (r.achievedAmount / (habit.targetAmount ?? 1)) * 100;
        return progress.clamp(0, 100).toDouble(); //cast to double
      }).toList();

      data[habit.title] = percentages;
    }

    return data;
  }

  // double getTabCompletion(HabitFrequency frequency) {
  //   // Get all records for habits of this frequency
  //   final records = currentRecords.values
  //       .where((r) => findHabit(r.habitId)?.frequency == frequency)
  //       .toList();
  //
  //   if (records.isEmpty) return 0;
  //
  //   double total = 0;
  //
  //   for (var record in records) {
  //     final habit = findHabit(record.habitId);
  //     if (habit == null) continue;
  //
  //     // Calculate progress % for this record
  //     // final progress = (record.achievedAmount / habit.targetAmount ?? 1) * 100;
  //     // total += progress;
  //
  //     if (habit.targetAmount != null && habit.targetAmount! > 0) {
  //       final progress = (record.achievedAmount / habit.targetAmount!) * 100;
  //       total += progress;
  //     }
  //
  //   }
  //
  //   // Return average percentage
  //   return total / records.length; //average completion %
  // }

  /// Finalize a record when its period ends: make sure achieved flag is set correctly and persist.
  // Future<void> finalizeRecord(HabitRecord record, int target) async {
  //   if (record.achievedAmount >= target) {
  //     record.achieved = true;
  //     record.streakCount += 1;
  //     record.points = 10; //award 10 points per streak
  //     //check the previous record for streak continuation
  //     final last = await repo.getPreviousRecord(record.habitId, record.periodStart);
  //     if (last != null && last.achieved) {
  //       record.streakCount = last.streakCount + 1;
  //     } else {
  //       record.streakCount = 1;
  //     }
  //   } else {
  //     record.achieved = false;
  //     record.streakCount = 0;
  //     //record.points = 0;
  //   }
  //
  //   await repo.upsertRecord(record);
  //   currentRecords[record.habitId] = record;
  //   currentRecords.refresh();
  // }

  Future<void> finalizeRecord(HabitRecord record, int target, {bool revoke = false}) async {
    if (revoke) {
      // 🔄 Revoke achievement
      record.achieved = false;
      record.achievedAmount = 0;
      record.streakCount = 0;
      record.points = 0; // reset awarded points
    } else {
      // ✅ Mark as achieved
      if (record.achievedAmount >= target) {
        record.achieved = true;

        // check the previous record for streak continuation
        final last = await repo.getPreviousRecord(record.habitId, record.periodStart);
        if (last != null && last.achieved) {
          record.streakCount = last.streakCount + 1;
        } else {
          record.streakCount = 1;
        }

        record.points = 10 * record.streakCount;
        // 👆 optionally cumulative (10 × streak length)
        // or just: record.points = 10; if you want fixed award
      } else {
        record.achieved = false;
        record.streakCount = 0;
        record.points = 0;
      }
    }

    await repo.upsertRecord(record);
    currentRecords[record.habitId] = record;
    currentRecords.refresh();
  }

/// Delete a single habit by its ID
Future<void> deleteHabit(String habitId) async {
  try {
    await repo.deleteHabit(habitId); // remove from storage
    habits.removeWhere((h) => h.id == habitId);
    currentRecords.remove(habitId);
    inputTargetAmountCtrl[habitId]?.dispose();
    inputTargetAmountCtrl.remove(habitId);
    // also remove from habits list etc
  } catch (e) {
    debugPrint("Error deleting habit $habitId: $e");
  }
}

/// Delete all habits
Future<void> deleteAllHabits() async {
  try {
    await repo.clearAllHabits(); // clear from storage
    habits.clear();
    currentRecords.clear();
  } catch (e) {
    debugPrint("Error deleting all habits: $e");
  }
}
}

