import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
//import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/game_log.dart';
import 'package:smart_habit_tracker/Gamification/game_repository.dart';
import 'package:smart_habit_tracker/Habits/controllers/color_picker_controller.dart';
import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
import 'package:smart_habit_tracker/Habits/repos/notification_repo.dart';
import '../models/app_notification.dart';
import '../models/habit_log.dart';
import '../models/habit_model.dart';
import '../repos/habit_repository.dart';
import '../services/habits_notification_service.dart';


class HabitController extends GetxController {
  final HabitRepository repo;
  final HabitsNotificationService notificationService;
  final NotificationRepository notificationRepository;

  HabitController(this.repo, this.notificationService, this.notificationRepository); //this.notificationService);

  var unreadCount = 0.obs;
  var notifications = <AppNotification>[].obs;

  //Timer? _pollTimer;

  final _debounceTimers = <String, Timer>{};

  final trackWithGoal = false.obs;
  final enableStartDate = false.obs;
  final enableEndDate = false.obs;
  final enableReminder = false.obs;
  //final currentStreak = HabitRecord.streakCount.obs;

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
  // NEW FLAG: Tracks if the user has clicked on the frequency control at least once.
  final isFrequencyTouched = false.obs;
  //final frequency = Rx<HabitFrequency>(HabitFrequency.daily).obs;

  final isIconTouched = false.obs;
  final isColorTouched = false.obs;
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

  final DateTime defaultTime = DateTime(0, 1, 1, 8, 0); //8:00 AM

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
  final trackGoalError = RxnString();
  final targetError = RxnString();
  final startDateError = RxnString();
  final endDateError = RxnString();
  //final reminderTimeError = RxnString();



  // bool get isValid {
  //   return titleCtrl.text.trim().isNotEmpty &&
  //       measurementCtrl.text.trim().isNotEmpty &&
  //       targetCtrl.text.trim().isNotEmpty &&
  //       endDate.value != null &&
  //       (pickedDefault.value != null || customTime.value != null);
  // }

  String formatDate(DateTime d) => DateFormat('dd/MM/yy').format(d);

  String formatFormDate(DateTime d) => DateFormat('MMM d').format(d);
  /// Format DateTime (time portion only) for display as "08:00 AM"
  String formatReminderTime(DateTime dt) {
    return DateFormat.jm().format(dt); // "08:00 AM"
  }

  // StreamSubscription? _notificationSubscription;
  // Box? _notificationBox;

  // StreamSubscription<BoxEvent>? _notificationSubscription;
  // Timer? _pollingTimer;


  @override
  void onInit() async{
    super.onInit();
    loadHabits();
    loadRecords();
    loadNotifications(); // Initial load
    //_setupNotificationWatcher(); // Setup real-time listener
    //_startPollingBackup(); // Backup polling mechanism
    //_setupNotificationListener();
    //_listenToNotificationChanges();
    //WidgetsBinding.instance.addObserver(this);
    //loadNotifications();

    // start short polling while app is foregrounded
    // _startPolling();
  }

  // Future<void> _setupNotificationWatcher() async {
  //   try {
  //     // Ensure box is open
  //     if (!Hive.isBoxOpen('notificationBox')) {
  //       await Hive.openBox('notificationBox');
  //     }
  //
  //     final box = Hive.box('notificationBox');
  //
  //     // Watch for any changes to the box
  //     _notificationSubscription = box.watch().listen(
  //           (BoxEvent event) {
  //         debugPrint('📬 Notification box changed - Key: ${event.key}, Deleted: ${event.deleted}');
  //         loadNotifications();
  //       },
  //       onError: (error) {
  //         debugPrint('❌ Error watching notification box: $error');
  //       },
  //     );
  //
  //     debugPrint('✅ Notification watcher setup complete');
  //   } catch (e) {
  //     debugPrint('❌ Failed to setup notification watcher: $e');
  //   }
  // }

  // void _startPollingBackup() {
  //   _pollingTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
  //     debugPrint('🔄 Polling for notification updates...');
  //     loadNotifications();
  //   });
  // }
  // Add this method to listen for real-time changes
  // Future<void> _setupNotificationListener() async {
  //   _notificationBox = await Hive.openBox('notificationBox');
  //
  //   // Listen to box changes
  //   _notificationBox!.watch().listen((event) {
  //     // Reload notifications whenever the box changes
  //     loadNotifications();
  //     debugPrint('📬 Notification box updated');
  //   });
  // }

  // void _listenToNotificationChanges() {
  //   final box = Hive.box('notificationBox');
  //
  //   _notificationSubscription = box.watch().listen((BoxEvent event) {
  //     loadNotifications(); // Auto-reload when box changes
  //     debugPrint('📬 Notification box updated');
  //   });
  // }

  // @override
  // void onClose() {
  //   _notificationSubscription?.cancel();
  //   _pollingTimer?.cancel();
  //   //_notificationSubscription?.cancel();
  //   //_notificationBox?.close();
  //   super.onClose();
  // }

  // @override
  // void onClose() {
  //   _stopPolling();
  //   WidgetsBinding.instance.removeObserver(this);
  //   super.onClose();
  // }
  // App lifecycle listener: refresh on resume
  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   if (state == AppLifecycleState.resumed) {
  //     loadNotifications();
  //     _startPolling(); // ensure polling running
  //   } else if (state == AppLifecycleState.paused ||
  //       state == AppLifecycleState.inactive) {
  //     _stopPolling();
  //   }
  // }
  // void _startPolling() {
  //   _pollTimer?.cancel();
  //   // Poll every 3 seconds (demo-friendly). Increase if you prefer less frequent IO.
  //   _pollTimer = Timer.periodic(const Duration(seconds: 3), (_) => loadNotifications());
  // }

  // void _stopPolling() {
  //   _pollTimer?.cancel();
  //   _pollTimer = null;
  // }

  // Future<void> loadReminders() async {
  //   final reminders = await notificationService.fetchReminders();
  //   print("📌 Reminders from server: $reminders");
  // }

  Future<void> loadNotifications() async {
    try {
      final all = notificationRepository.getAllNotifications();
      final currentCount = notifications.length;
      notifications.assignAll(all.reversed.toList());
      notifications.refresh();
      unreadCount.value = notifications.where((n) => !n.read).length;

      debugPrint('📋 Loaded ${notifications.length} notifications (was $currentCount)');
      debugPrint('🔔 Unread count: ${unreadCount.value}');
    } catch (e) {
      debugPrint('❌ Error loading notifications: $e');
    }
  }

  // Future<void> loadNotifications() async {
  //   // read from repo (reads from the Hive box)
  //   final all = notificationRepository.getAllNotifications();
  //   // reverse so newest first if you want
  //   notifications.assignAll(all.toList());
  //   unreadCount.value = notifications.where((n) => !n.read).length;
  // }
  // Future<void> refreshNotifications() async {
  //   await loadNotifications(); // 👈 call this after background save
  // }

  // Add method to manually refresh (call this when opening notification page)
  Future<void> refreshNotifications() async {
    debugPrint('🔃 Manual refresh triggered');
    await loadNotifications();
  }
  // Future<void> loadNotifications() async {
  //   // read from repo (reads from the Hive box)
  //   final all = notificationRepository.getAllNotifications();
  //   // reverse so newest first if you want
  //   notifications.assignAll(all.reversed.toList());
  //   unreadCount.value = notifications.where((n) => !n.read).length;
  // }
  // Future<void> refreshNotifications() async {
  //   await loadNotifications(); // 👈 call this after background save
  // }

  Future<void> markAsRead(AppNotification n) async {
    await notificationRepository.markAsRead(n.id);
    await loadNotifications();
    notifications.refresh();
  }
  Future<void> deleteNotification(String id) async {
    notifications.removeWhere((n) => n.id == id);
    unreadCount.value = notifications.where((n) => !n.read).length;
    notifications.refresh();
    await notificationRepository.deleteNotification(id);
  }
  Future<void> markAllAsRead() async {
    await notificationRepository.markAllAsRead();
    await loadNotifications();
    notifications.refresh();
  }

  Future<void> clearAll() async {
    await notificationRepository.clearAll();
    notifications.clear();
    unreadCount.value = 0;
  }

  Future<void> loadRecords() async{
    final records = repo.getAllCurrentRecords();
    currentRecords.assignAll({
      for (var record in records) record.habitId: record,
    });
    //currentRecords.refresh();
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

  String formatHabitSchedule(Habit habit) {
    const weekdays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

    if (habit.frequency == HabitFrequency.daily) {
      return ""; // show all days
    }

    if (habit.frequency == HabitFrequency.weekly) {
      if (habit.weekDays == null || habit.weekDays!.isEmpty) {
        return "No days selected";
      }
      return habit.weekDays!
          .map((d) => weekdays[(d - 1) % 7]) // convert 1-7 → Mon-Sun
          .join(", ");
    }

    if (habit.frequency == HabitFrequency.monthly) {
      if (habit.monthlyDay == null) return "No day selected";
      return "Day ${habit.monthlyDay}";
    }

    return "";
  }

  bool validateForm() {
    bool valid = true;

    titleError.value = titleCtrl.text.trim().isEmpty ? "Title is required" : null;

    //my initial trackWithGoal error function
    // if(trackWithGoal.value && measurementCtrl.text.trim().isEmpty){
    //   trackGoalError.value = "Measurement unit is required";
    // }else if(trackWithGoal.value && targetCtrl.text.trim().isEmpty) {
    //   trackGoalError.value = "Target amount is required";
    // }else if(trackWithGoal.value && targetCtrl.text.trim().isEmpty && measurementCtrl.text.trim().isEmpty){
    //   trackGoalError.value = null;
    // }else{
    //   trackGoalError.value = null;
    // }

    //new trackWithGoal function
    if (trackWithGoal.value) {
      final hasMeasurement = measurementCtrl.text.trim().isNotEmpty;
      final hasTarget = targetCtrl.text.trim().isNotEmpty;

      if (hasMeasurement && !hasTarget) {
        trackGoalError.value = "Please input your Target Amount";
      } else if (!hasMeasurement && hasTarget) {
        trackGoalError.value = "Please input Measurement Unit";
      } else {
        trackGoalError.value = null; // both empty OR both filled → no error
      }
    } else {
      trackGoalError.value = null;
    }

    // if (trackWithGoal.value) {
    //   measurementError.value = measurementCtrl.text.trim().isEmpty ? "Measurement unit is required" : null;
    //   targetError.value = targetCtrl.text.trim().isEmpty ? "Target amount is required" : null;
    // } else {
    //   measurementError.value = null;
    //   targetError.value = null;
    // }
    // measurementError.value = measurementCtrl.text.trim().isEmpty ? "Measurement unit is required" : null;
    // targetError.value = targetCtrl.text.trim().isEmpty ? "Target amount is required" : null;
    // startDateError.value = startDate.value == null ? "Start date is required" : null;
    // endDateError.value = endDate.value == null ? "End date is required" : null;
    // reminderTimeError.value = (pickedDefault.value == null && customTime.value == null) ? "Reminder time is required" : null;


    // ✅ Only validate if switch is ON

    // startDateError.value = enableStartDate.value && startDate.value == null ? "Start date is required" : null;
    // endDateError.value   = enableEndDate.value && endDate.value == null ? "End date is required" : null;
    // reminderTimeError.value = enableReminder.value &&
    //     pickedDefault.value == null &&
    //     customTime.value == null
    //     ? "Reminder time is required"
    //     : null;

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
        trackGoalError.value != null
        //measurementError.value != null ||
        //targetError.value != null
        //startDateError.value != null ||
        //endDateError.value != null
        //|| reminderTimeError.value !=null
    ) {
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
      hasStartDate: enableStartDate.value,
      hasEndDate: enableEndDate.value,
      hasReminder: enableReminder.value,
      startDate: enableStartDate.value ? (startDate.value ?? DateTime.now()) : DateTime.now(),
      endDate: enableEndDate.value ? endDate.value : null,
      reminderTime: enableReminder.value
          ? (pickedDefault.value ?? customTime.value ?? defaultTime)
          : defaultTime,
      // startDate: startDate.value ?? DateTime.now(),
      // endDate: endDate.value,
      // reminderTime: pickedDefault.value ??
      //     customTime.value ??
      //     defaultTime, // stored as DateTime
      reminderMessage: reminderMessageCtrl.text.trim().isEmpty? null: reminderMessageCtrl.text.trim(),
      weekDays: weekDays,
      monthlyDay: monthlyDay,
    );

    await repo.addHabit(habit);

    await notificationService.scheduleHabitReminder(habit);

    // await notificationService.scheduleHabitReminder(
    //   habitId: habit.id,
    //   habitName: habit.title,
    // );

    // schedule local notification (still useful while backend push not ready)
    // Schedule notification if reminderTime is set
    // if (habit.reminderTime.isAfter(DateTime.now())) {
    //   await notificationService.scheduleHabitReminder(habit);
    // }

    // update reactive lists
    habits.add(habit);
    final newRecord = await createNewRecordForHabit(habit, DateTime.now());
    currentRecords[habit.id] = newRecord;
    // final box = await Hive.openBox('habitBox');
    // final box2 = await Hive.openBox('habitRecordBox');
    // final box3 = await Hive.openBox('notificationBox');
    // print("📦 Hive habits count: ${box.length}");
    // print("📦 Hive habits: ${box.values.toList()}");
    // print("📦 Hive habits count: ${box2.length}");
    // print("📦 Hive habits: ${box2.values.toList()}");
    // print("📦 Hive habits count: ${box3.length}");
    // print("📦 Hive habits: ${box3.values.toList()}");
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
    // RESET NEW FLAG: Must be false when the form is cleared
    isFrequencyTouched.value = false;
    selectedWeekly.clear();
    selectedMonthlyDay.value = null;

    // Clear dates
    startDate.value = null;
    endDate.value = null;


    // Clear reminder times
    pickedDefault.value = null;
    customTime.value = null;

    // reset switches
    enableStartDate.value = false;
    enableEndDate.value = false;
    enableReminder.value = false;

    //Reset "track with goal"

      trackWithGoal.value = false;
      measurementCtrl.clear();
      targetCtrl.clear();


    // Clear error messages
    titleError.value = null;
    frequencyError.value = null;
    trackGoalError.value = null;
    measurementError.value = null;
    targetError.value = null;
    startDateError.value = null;
    endDateError.value = null;
    //reminderTimeError.value = null;

    // Reset icon and color controllers to defaults
    try {
      final iconCtrl = Get.find<IconPickerController>();
      final colorCtrl = Get.find<ColorPickerController>();

      iconCtrl.selectedIcon.value = Icons.calendar_today; // preferred default
      colorCtrl.selectedColor.value = const Color(0xFFF08787); // preferred default
    } catch (e) {
      //print('Error resetting icon/color controllers: $e');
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

    //startDate.value = habit.startDate;

    // -------- Start date switch + value --------
    // Prefer explicit flag on the Habit model if present (hasStartDate), otherwise fallback:
    if ((habit as dynamic).hasStartDate is bool) {
      enableStartDate.value = (habit as dynamic).hasStartDate as bool;
      startDate.value = enableStartDate.value ? habit.startDate : null;
    } else {
      // fallback: treat startDate as enabled if habit.startDate is non-null
      enableStartDate.value = habit.startDate != null;
      startDate.value = habit.startDate;
    }

    //endDate.value = habit.endDate;

    // -------- End date switch + value --------
    if ((habit as dynamic).hasEndDate is bool) {
      enableEndDate.value = (habit as dynamic).hasEndDate as bool;
      endDate.value = enableEndDate.value ? habit.endDate : null;
    } else {
      enableEndDate.value = habit.endDate != null;
      endDate.value = habit.endDate;
    }

    // Reminder time
    // if (defaultOptions.any((d) =>
    // d.hour == habit.reminderTime.hour &&
    //     d.minute == habit.reminderTime.minute)) {
    //   pickedDefault.value = habit.reminderTime;
    //   customTime.value = null;
    // } else {
    //   customTime.value = habit.reminderTime;
    //   pickedDefault.value = null;
    // }

    // -------- Reminder switch + value --------
    if ((habit as dynamic).hasReminder is bool) {
      enableReminder.value = (habit as dynamic).hasReminder as bool;
    } else {
      // If reminderTime equals the default fallback (8:00 AM) we assume it wasn't intentionally set
      final r = habit.reminderTime;
      enableReminder.value = r != null &&
          !(r.hour == defaultTime.hour && r.minute == defaultTime.minute);
    }

    // Populate pickedDefault/customTime as before (so ReminderTimePicker shows the correct control)
    final rTime = habit.reminderTime;
    if (rTime != null && defaultOptions.any((d) => d.hour == rTime.hour && d.minute == rTime.minute)) {
      pickedDefault.value = rTime;
      customTime.value = null;
    } else {
      customTime.value = rTime;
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
      hasStartDate: enableStartDate.value,
      hasEndDate: enableEndDate.value,
      hasReminder: enableReminder.value,
      startDate: enableStartDate.value ? (startDate.value ?? DateTime.now()) : DateTime.now(),
      endDate: enableEndDate.value ? endDate.value : null,
      reminderTime: enableReminder.value
          ? (pickedDefault.value ?? customTime.value ?? defaultTime)
          : defaultTime,

      // startDate: startDate.value ?? DateTime.now(),
      // endDate: endDate.value ?? habit.endDate,
      // reminderTime: pickedDefault.value ?? customTime.value ?? habit.reminderTime,
      reminderMessage: reminderMessageCtrl.text.trim().isEmpty
          ? null
          : reminderMessageCtrl.text.trim(),
      weekDays: frequency.value == HabitFrequency.weekly ? selectedWeekly.toList() : habit.weekDays,
      monthlyDay: frequency.value == HabitFrequency.monthly ? selectedMonthlyDay.value : habit.monthlyDay,
    );

    // Persist updated habit in repository
    await repo.updateHabit(updatedHabit); // <-- make sure your repo has an updateHabit method

    await notificationService.scheduleHabitReminder(updatedHabit);

    // await notificationService.scheduleHabitReminder(
    //   habitId: habit.id,
    //   title: habit.title,
    //   body: "Don't forget your habit!",
    //   repeatType: RepeatType.weekly,
    //   weekdays: [1, 3, 5], // example Mon, Wed, Fri
    //   reminderTime: habit.reminderTime,
    //   startDate: habit.startDate,
    //   endDate: habit.endDate,
    // );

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

    // await notificationService.cancelHabitReminder(habit.id);
    // await notificationService.scheduleHabitReminder(
    //   habitId: habit.id,
    //   habitName: habit.title,
    // );

    // Optionally, reschedule notifications if reminder time changed
    // await notificationService.scheduleHabitReminder(updatedHabit);
  }


  /// Compute periodStart for the habit based on its frequency (simple, robust rules).
  // DateTime _computePeriodStart(Habit habit, DateTime now) {
  //   // Extract hour/minute directly from the saved reminderTime
  //   final reminder = habit.reminderTime;
  //   final hour = reminder.hour;
  //   final minute = reminder.minute;
  //
  //   if (habit.frequency == HabitFrequency.daily) {
  //     return DateTime(now.year, now.month, now.day, hour, minute);
  //   }
  //
  //   if (habit.frequency == HabitFrequency.weekly && habit.weekDays != null) {
  //     // For weekly, pick the *next* occurrence of any selected weekday
  //     // (If user picked multiple, you may need the soonest upcoming one)
  //     final weekday = habit.weekDays!.first; // you can change logic to loop
  //     int diff = weekday - now.weekday;
  //     if (diff < 0) diff += 7;
  //     final targetDay = now.add(Duration(days: diff));
  //     return DateTime(targetDay.year, targetDay.month, targetDay.day, hour, minute);
  //   }
  //
  //   if (habit.frequency == HabitFrequency.monthly && habit.monthlyDay != null) {
  //     final day = habit.monthlyDay!;
  //     final targetDay = DateTime(now.year, now.month, day, hour, minute);
  //     if (targetDay.isBefore(now)) {
  //       final nextMonth = DateTime(now.year, now.month + 1, day, hour, minute);
  //       return nextMonth;
  //     }
  //     return targetDay;
  //   }
  //
  //   // fallback
  //   return now;
  // }

  DateTime _computePeriodStart(Habit habit, DateTime now) {
    // ✅ Use reminder time if available, else fallback to 8:00 AM
    final reminder = habit.reminderTime?? defaultTime;
    final hour = reminder.hour;
    final minute = reminder.minute;

    if (habit.frequency == HabitFrequency.daily) {
      return DateTime(now.year, now.month, now.day, hour, minute);
    }

    if (habit.frequency == HabitFrequency.weekly && habit.weekDays != null && habit.weekDays!.isNotEmpty) {
      DateTime? soonest;

      for (var weekday in habit.weekDays!) {
        int diff = weekday - now.weekday;
        if (diff < 0) diff += 7; // push to next week if already passed

        final candidate = now.add(Duration(days: diff));
        final candidateDate = DateTime(candidate.year, candidate.month, candidate.day, hour, minute);

        // ⏩ If today is selected but the reminder time is already in the past → move to next week
        if (diff == 0 && candidateDate.isBefore(now)) {
          final nextWeek = candidate.add(const Duration(days: 7));
          final nextWeekDate = DateTime(nextWeek.year, nextWeek.month, nextWeek.day, hour, minute);
          if (soonest == null || nextWeekDate.isBefore(soonest)) {
            soonest = nextWeekDate;
          }
        } else {
          if (soonest == null || candidateDate.isBefore(soonest)) {
            soonest = candidateDate;
          }
        }
      }

      return soonest!;
    }

    if (habit.frequency == HabitFrequency.monthly && habit.monthlyDay != null) {
      final day = habit.monthlyDay!;

      // ✅ Helper: get the last valid day of a month
      int lastDayOfMonth(int year, int month) {
        final beginningNextMonth = (month == 12)
            ? DateTime(year + 1, 1, 1)
            : DateTime(year, month + 1, 1);
        return beginningNextMonth.subtract(const Duration(days: 1)).day;
      }

      // Clamp chosen day to the last valid day of this month
      final thisMonthDay = day.clamp(1, lastDayOfMonth(now.year, now.month));
      var targetDay = DateTime(now.year, now.month, thisMonthDay, hour, minute);

      if (targetDay.isBefore(now)) {
        // If already past, compute next month
        final nextMonth = (now.month == 12)
            ? DateTime(now.year + 1, 1, 1)
            : DateTime(now.year, now.month + 1, 1);
        final nextMonthDay = day.clamp(1, lastDayOfMonth(nextMonth.year, nextMonth.month));
        targetDay = DateTime(nextMonth.year, nextMonth.month, nextMonthDay, hour, minute);
      }

      return targetDay;
    }

    // fallback if no valid frequency
    return DateTime(now.year, now.month, now.day, hour, minute);
  }

  /// Return existing record for the current period or create one if none exists.
  // HabitRecord getOrCreateRecordForNow(Habit h) {
  //   final records = repo.recordsForHabit(h.id);
  //   final now = DateTime.now();
  //
  //   // compute the intended start for *this* period
  //   final periodStart = _computePeriodStart(h, now);
  //
  //   final match = records.where((r) => r.periodStart == periodStart).toList();
  //   if (match.isNotEmpty) return match.first;
  //
  //   // Create and persist new record
  //   final newRecord = HabitRecord(
  //     id: '${h.id}_${periodStart.toIso8601String()}',
  //     habitId: h.id,
  //     periodStart: periodStart,
  //     achievedAmount: 0,
  //     achieved: false,
  //     habitTitle: h.title,
  //     habitIconCode: h.iconCode,
  //     habitIconFontFamily: h.iconFontFamily,
  //   );
  //
  //   // use repository to persist (works whether you use HiveObjects or not)
  //   repo.upsertRecord(newRecord);
  //   return newRecord;
  // }

  HabitRecord getOrCreateRecordForNow(Habit h) {
    final records = repo.recordsForHabit(h.id);
    final now = DateTime.now();

    // compute the intended start for *this* period
    final periodStart = _computePeriodStart(h, now);

    // check if record already exists for this period
    final match = records.where((r) => r.periodStart == periodStart).toList();
    if (match.isNotEmpty) return match.first;

    // 🧩 find the last previous record
    HabitRecord? lastRecord;
    if (records.isNotEmpty) {
      // sort descending to get most recent
      records.sort((a, b) => b.periodStart.compareTo(a.periodStart));
      lastRecord = records.firstWhere(
            (r) => r.periodStart.isBefore(periodStart),
        orElse: () => records.first,
      );
    }

    // default streak/points
    int streakCount = 0;
    int points = 0;

    // 🧠 if last record exists and was achieved, carry over streak and points
    if (lastRecord != null && lastRecord.achieved) {
      streakCount = lastRecord.streakCount;
      points = lastRecord.points;
    }

    // 🏗️ Create and persist new record
    final newRecord = HabitRecord(
      id: '${h.id}_${periodStart.toIso8601String()}',
      habitId: h.id,
      periodStart: periodStart,
      achievedAmount: 0,
      achieved: false,
      habitTitle: h.title,
      habitIconCode: h.iconCode,
      habitIconFontFamily: h.iconFontFamily,
      streakCount: streakCount,
      points: points,
    );

    // use repository to persist
    repo.upsertRecord(newRecord);
    return newRecord;
  }


  HabitRecord? getLatestRecord(String habitId) {
    // 1. Check the currentRecords cache first
    final current = currentRecords[habitId];
    if (current != null) return current;

    // 2. Otherwise, pull from repo
    final records = repo.recordsForHabit(habitId);
    if (records.isEmpty) return null;

    // Sort by periodStart descending
    records.sort((a, b) => b.periodStart.compareTo(a.periodStart));
    return records.first;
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
      habitTitle: h.title,
      habitIconCode: h.iconCode,
      habitIconFontFamily: h.iconFontFamily,
    );
    await repo.upsertRecord(newRecord);
    return newRecord;
  }

  // /// Increment a record by [amount]. Provide the [target] so we can clamp and set achieved.
  // Future<void> incrementRecord(HabitRecord record, int target, {int amount = 1}) async {
  //   record.achievedAmount = min(record.achievedAmount + amount, target);

  //   if (record.achievedAmount >= target) {
  //     // Reached the target, finalize streak
  //     await finalizeRecord(record, target);
  //      // ✅ Give points
  //  // _addGameLog(record, points: 10); 
  //   } else {
  //     record.achieved = false;
  //     record.streakCount = 0; // reset if target not met
  //     record.points = 0;
  //     await repo.upsertRecord(record);
  //   }

  //   // Update local reactive maps
  //   habits.refresh();
  //   currentRecords[record.habitId] = record;
  //   currentRecords.refresh();
  // }

  // /// Decrement a record by [amount]. Provide the habit [target] so we can update achieved flag.
  // Future<void> decrementRecord(HabitRecord record, int target, {int amount = 1}) async {
  //   record.achievedAmount = max(0, record.achievedAmount - amount);

  //   if (record.achievedAmount >= target) {
  //     // Still at or above target → finalize streak
  //     await finalizeRecord(record, target);
  //   } else {
  //     record.achieved = false;
  //     record.streakCount = 0;
  //     record.points = 0;
  //     await repo.upsertRecord(record);

  //     //_addGameLog(record, points: -10);
  //   }

  //   habits.refresh();
  //   currentRecords[record.habitId] = record;
  //   currentRecords.refresh();
  // }

  // Future<void> toggleDone(HabitRecord record, bool value) async {
  //   if (value) {
  //     // ✅ user checked → finalize as achieved
  //     record.achievedAmount = 1;
  //     await finalizeRecord(record, 1);
  //     // ✅ Checked → add points
  //  // _addGameLog(record, points: 10);
  //   } else {
  //     //user unchecked → revoke achievement
  //     await finalizeRecord(record, 1, revoke: true);
  //     record.achieved = false;
  //     record.streakCount = 0;
  //     record.points = 0;
  //     await repo.upsertRecord(record);
  //       // ❌ Unchecked → subtract points
  //  // _addGameLog(record, points: -10);
  //   }

  //   habits.refresh();
  //   currentRecords[record.habitId] = record;
  //   currentRecords.refresh();
  // }


  // NOTE: I'm assuming min() and max() are imported from 'dart:math'

/// Increment a record by [amount]. Provide the [target] so we can clamp and set achieved.
Future<void> incrementRecord(HabitRecord record, int target, {int amount = 1}) async {
  // 1. Capture the current achievement status BEFORE the increment
  final bool wasAchievedBefore = record.achievedAmount >= target;

  // 2. Perform the increment and clamp to target
  record.achievedAmount = min(record.achievedAmount + amount, target);

  // 3. Capture the new achievement status
  final bool isAchievedNow = record.achievedAmount >= target;

  // --- Logic for Achievement/Point Award ---
  if (isAchievedNow && !wasAchievedBefore) {
    // 🏆 CASE: Achievement JUST reached (e.g., from 9/10 to 10/10)
    await finalizeRecord(record, target);
  } else if (isAchievedNow && wasAchievedBefore) {
    // 🛑 CASE: Still Achieved (e.g., 10/10 to 10/10)
    // Only update the record data, but DO NOT re-award points or re-calculate streak.
    //await repo.upsertRecord(record); //this line was commented out at last update made
  } else {
    // CASE: Still Not Achieved (e.g., 3/10 to 4/10)
    // The previous logic for unachieved records remains valid here, ensuring no points/streak are set.
    // record.achieved = false; //starting from here, three lines were commented out at last update made
    // record.streakCount = 0;
    // record.points = 0;
    await repo.upsertRecord(record);
  }

  // Update local reactive maps
  // (Moving these outside the conditional block is fine as they should always update)
  habits.refresh();
  currentRecords[record.habitId] = record;
  currentRecords.refresh();
}

// -----------------------------------------------------------------------------

/// Decrement a record by [amount]. Provide the habit [target] so we can update achieved flag.
// Future<void> decrementRecord(HabitRecord record, int target, {int amount = 1}) async {
//   // 1. Capture the current achievement status BEFORE the decrement
//   final bool wasAchievedBefore = record.achievedAmount >= target;

//   // 2. Perform the decrement and clamp to 0
//   record.achievedAmount = max(0, record.achievedAmount - amount);

//   // 3. Capture the new achievement status
//   final bool isAchievedNow = record.achievedAmount >= target;

//   // --- Logic for Deduction/Revoke ---
//   if (wasAchievedBefore && !isAchievedNow) {
//     // ❌ CASE: Achievement JUST revoked (e.g., from 10/10 to 9/10)
//     // The finalizeRecord function will handle point deduction (if points exist).
//     await finalizeRecord(record, target); // finalizeRecord handles the logic to check if points need revoking
//   } else if (!isAchievedNow && !wasAchievedBefore) {
//     // 🛑 CASE: Still Not Achieved (e.g., 4/10 to 3/10)
//     // No points awarded, no points to revoke. Just save the progress update.
//     record.achieved = false;
//     record.streakCount = 0;
//     record.points = 0;
//     await repo.upsertRecord(record);
//   } else {
//     // CASE: Still Achieved (e.g., from 11/10 to 10/10, or from 10/10 to 10/10 if amount was 0)
//     // The achievement flag and points are still valid. Just update record data.
//     await repo.upsertRecord(record);
//   }

//   habits.refresh();
//   currentRecords[record.habitId] = record;
//   currentRecords.refresh();
// }

//recent decrementRecord method that was commented out
// Future<void> decrementRecord(HabitRecord record, int target, {int amount = 1}) async {
//   final bool wasAchievedBefore = record.achievedAmount >= target;
//   record.achievedAmount = max(0, record.achievedAmount - amount);
//   final bool isAchievedNow = record.achievedAmount >= target;
//
//   if (wasAchievedBefore && !isAchievedNow) {
//     // This calls finalizeRecord ONLY when the count drops below the target (e.g., 10/10 -> 9/10).
//     await finalizeRecord(record, target, revoke: true);// revoke: true was added to this line at last update made
//   // } else if (!isAchievedNow && !wasAchievedBefore) { // from this line down to before the next else statement, was commented out at last update made
//   //   // Still Not Achieved (e.g., 4/10 -> 3/10). Only save progress.
//   //   record.achieved = false;
//   //   record.streakCount = 0;
//   //   record.points = 0;
//   //   await repo.upsertRecord(record);
//   } else {
//     // Still Achieved (e.g., 11/10 -> 10/10). Only save progress.
//     await repo.upsertRecord(record);
//   }
//
//   habits.refresh();
//   currentRecords[record.habitId] = record;
//   currentRecords.refresh();
// }

  Future<void> decrementRecord(HabitRecord record, int target, {int amount = 1}) async {
    // Save the record state *before* decrementing
    final bool wasAchievedBefore = record.achievedAmount >= target;
    //final bool wasAchievedState = record.achieved;

    // Get previous record *before* updating points/streak
    final previous = await repo.getPreviousRecord(record.habitId, record.periodStart);
    final int previousStreak = previous?.streakCount ?? 0;
    final int previousPoints = previous?.points ?? 0;

    // Decrement the achieved amount
    record.achievedAmount = max(0, record.achievedAmount - amount);
    final bool isAchievedNow = record.achievedAmount >= target;

    // --- CHANGE START: Unified Logic for State Change and Revocation ---

    // 1. If it was achieved and now it's not (revocation needed)
    if (wasAchievedBefore && !isAchievedNow) {
      // Temporarily set achieved = true so finalizeRecord knows we are revoking
      // an *already achieved* day (points were given, now taken away).
      // If finalizeRecord handles point/streak reset internally, this is safe.
      record.achieved = true;

      await finalizeRecord(record, target, revoke: true);

      // Since finalizeRecord should have reverted points/streak,
      // we only need to ensure the `achieved` flag reflects the current reality (not achieved).
      record.achieved = false;

      // 2. If it was already not achieved or still achieved (no state change required)
    } else if (isAchievedNow) {
      // Still achieved, just update amount
      record.achieved = true;
      // No change to streak/points, just persist the new amount
      await repo.upsertRecord(record);

    } else if (!isAchievedNow && !wasAchievedBefore) {
      // Was not achieved before and is still not achieved, just update amount
      // Ensure points/streak are correctly set to previous day's value if the previous day was achieved
      record.achieved = false;
      record.streakCount = previousStreak;
      record.points = previousPoints;
      await repo.upsertRecord(record);
    }

    // --- CHANGE END ---

    // The current fix ensures that if `finalizeRecord(revoke: true)` runs (case 1),
    // the `record` object's points and streak are updated inside that function,
    // and those updated values are what gets persisted when `finalizeRecord` calls upsert.
    currentRecords[record.habitId] = record;
    currentRecords.refresh();
    habits.refresh();
  }






// -----------------------------------------------------------------------------
// The toggleDone function logic is already correct for the single-step case (target=1)

Future<void> toggleDone(HabitRecord record, bool value) async {
  if (value) {
    // ✅ User checked → finalize as achieved
    record.achievedAmount = 1;

    if (!record.achieved) {
      // Only finalize if not already achieved
      await finalizeRecord(record, 1);
    } else {
      await repo.upsertRecord(record);
    }
  } else {
    // ❌ User unchecked → revoke achievement
    if (record.achieved) {
      await finalizeRecord(record, 1, revoke: true);
    } else {
      // If not previously achieved, just update the record without resetting streak
      final last = await repo.getPreviousRecord(record.habitId, record.periodStart);
      int previousStreak = 0;
      int previousPoints = 0;

      if (last != null && last.achieved) {
        previousStreak = last.streakCount;
        previousPoints = last.points;
      }

      record.achieved = false;
      record.streakCount = previousStreak; // ✅ restore streak
      record.points = previousPoints; // ✅ restore points
      await repo.upsertRecord(record);
    }
  }

  // ✅ Always update reactive state
  habits.refresh();
  currentRecords[record.habitId] = record;
  currentRecords.refresh();
}

  HabitRecord? getHabitWithHighestPoints() {
    // Pull all records from repo
    final allRecords = repo.getAllCurrentRecords();
    if (allRecords.isEmpty) return null;

    // Find the record with the highest points
    allRecords.sort((a, b) => b.points.compareTo(a.points));
    return allRecords.first;
  }





// _addGameLog(HabitRecord record, {Habit? habit, required int points}) async {
//   final gameController = Get.find<GameController>();
//   final GameRepository _repo = GameRepository();

//   final log = GameLog(
//     id: '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(999999)}',
//     date: DateTime.now(),
//     source: 'habit:${record.id}',
//     points: points,
//     habitTitle: record.habitTitle,
//     iconCode: record.habitIconCode,
//     iconFontFamily: record.habitIconFontFamily,
//     //iconCode: habit?.iconCode,
//     //iconFontFamily: habit?.iconFontFamily ?? 'MaterialIcons',
//     assetPath: habit?.iconCode == null 
//         ? habit?.iconFontFamily ?? AppImages.pngGoldCoin 
//         : null,
//   );
// print('${log.source},${log.iconCode}=======');
//   gameController.logs.add(log);
//   await _repo.saveLogs(gameController.logs);

//   gameController.totalPoints.value += points;
// }

// void _addGameLog(HabitRecord record, {Habit? habit, required int points}) async {
//   final gameController = Get.find<GameController>();
//   final GameRepository _repo = GameRepository();

//   final log = GameLog(
//     id: '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(999999)}',
//     date: DateTime.now(),
//     source: 'habit:${record.id}',
//     points: points,
//     habitTitle: record.habitTitle,
//     // iconCode: record.habitIconCode,
//     // iconFontFamily: record.habitIconFontFamily,
//     assetPath: habit?.iconCode == null 
//         ? habit?.iconFontFamily ?? AppImages.pngGoldCoin 
//         : null,
//   );

//   print('${log.source},${log.iconCode}=======');

//   gameController.logs.add(log);
//   await _repo.saveLogs(gameController.logs);

//   // ✅ Apply balance change, but never let it go below 0
//   gameController.totalPoints.value = 
//       (gameController.totalPoints.value + points).clamp(0, double.infinity).toInt();
// }


  // In your HabitController class...
  // void duplicateHabit(Habit originalHabit) {
  //   // Create a new Habit object from the original, but with a new unique ID.
  //   final newHabit = originalHabit.copyWith(
  //     id: Uuid().v4(), // Generate a new unique ID
  //     title: '${originalHabit.title} (Copy)',
  //   );
  //   habits.add(newHabit);
  //   _saveHabit(newHabit); // Assuming you have a function to save to the database
  // }


  /// Replace the record's achievedAmount with [value] (used by the tiny input box).
  /// Value is clamped between 0 and target.
  //recently commented out setRecordAmount method.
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

  Future<void> setRecordAmount(HabitRecord record, int value, int target) async {
    // Clamp the achieved amount to ensure it doesn't exceed the target
    record.achievedAmount = value.clamp(0, target);

    if (record.achievedAmount >= target) {
      // Case 1: ACHIEVED. Run the full finalize process (give points, update streak)
      // finalizeRecord handles setting record.achieved = true internally.
      await finalizeRecord(record, target);
    } else {
      // Case 2: NOT ACHIEVED YET (or partially achieved).

      // 1. Mark the current record as not achieved
      record.achieved = false;

      // 2. Fetch the state from the previous day's record
      final previous = await repo.getPreviousRecord(record.habitId, record.periodStart);

      // 3. Set the current record's streak and points to match the previous record's end state.
      // If no previous record exists, they default to 0 (which is correct).
      // This is the CRITICAL change: we inherit the previous streak/points.
      record.streakCount = previous?.streakCount ?? 0;
      record.points = previous?.points ?? 0;

      // 4. Persist the current amount and inherited points/streak
      await repo.upsertRecord(record);
    }

    // Always update reactive state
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
  // Map<String, List<double>> getProgressHistory(HabitFrequency frequency) {
  //   final habitsForFreq = habits.where((h) => h.frequency == frequency).toList();
  //
  //   final Map<String, List<double>> data = {};
  //
  //   for (var habit in habitsForFreq) {
  //     // All records of this habit, sorted by start date
  //     final records = currentRecords.values
  //         .where((r) => r.habitId == habit.id)
  //         .toList()
  //       ..sort((a, b) => a.periodStart.compareTo(b.periodStart));
  //
  //     // Convert each record into a percentage
  //     final List<double> percentages = records.map((r) {
  //       final progress = (r.achievedAmount / (habit.targetAmount ?? 1)) * 100;
  //       return progress.clamp(0, 100).toDouble(); //cast to double
  //     }).toList();
  //
  //     data[habit.title] = percentages;
  //   }
  //
  //   return data;
  // }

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


// NOTE: You must ensure you have imported 'dart:math' for Random()
// and that HabitRecord, GameController, GameLog, GameRepository,
// Get, etc., are all properly defined/imported in your actual file.

// Assuming these classes/variables are defined elsewhere for context:
// class HabitRecord { String id; String habitId; int achievedAmount; bool achieved; int points; int streakCount; String habitTitle; int habitIconCode; String habitIconFontFamily; DateTime periodStart; }
// class GameController { RxInt totalPoints; RxList<GameLog> logs; }
// class GameLog { String id; DateTime date; String source; int points; String habitTitle; int iconCode; String iconFontFamily; String? assetPath; }
// class GameRepository { Future<void> saveLogs(List<GameLog> logs); Future<HabitRecord?> getPreviousRecord(String habitId, DateTime periodStart); Future<void> upsertRecord(HabitRecord record); }
// final repo = GameRepository(); // Simplified repository access
// final currentRecords = RxMap<String, HabitRecord>(); // Simplified RxMap for records

  Future<void> finalizeRecord(HabitRecord record, int target, {bool revoke = false}) async {
    final gameController = Get.find<GameController>();
    final repo = this.repo;
    final gameRepo = GameRepository();

    // Debug
    // print('Finalizing Record: ${record.habitTitle}');
    // print('Achieved Amount: ${record.achievedAmount}, Target: $target, Revoke flag: $revoke');
    // print('Current Achieved Status: ${record.achieved}, Current Points: ${record.points}');

    // REVOKE / UNCOMPLETE case
    if (revoke || record.achievedAmount < target) {
      // Only act if this record was previously achieved and had points to remove
      if (record.achieved && record.points > 0) {
        final int removedPoints = record.points;
        //print('*** REVOKE ACTION: Deducting $removedPoints points ***');

        // Find previous record (if any) to restore its streak/points
        final previous = await repo.getPreviousRecord(record.habitId, record.periodStart);

        // Reset the current record's achieved flag because it's now un-achieved
        record.achieved = false;
        record.achievedAmount = min(record.achievedAmount, target - 1); // keep amount consistent

        // If there is a previous achieved record, restore its streak/points as the "baseline"
        if (previous != null && previous.achieved) {
          record.streakCount = previous.streakCount;
          record.points = previous.points;
        } else {
          record.streakCount = 0;
          record.points = 0;
        }

        // persist change
        await repo.upsertRecord(record);
        currentRecords[record.habitId] = record;
        currentRecords.refresh();

        // Deduct removed points from total points and add a negative GameLog entry
        gameController.totalPoints.value -= removedPoints;

        final revokeLog = GameLog(
          id: '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(999999)}',
          date: DateTime.now(),
          source: 'habit_revoke:${record.id}',
          points: -removedPoints,
          habitTitle: record.habitTitle,
          iconCode: record.habitIconCode,
          iconFontFamily: record.habitIconFontFamily,
        );
        gameController.logs.add(revokeLog);
        await gameRepo.saveLogs(gameController.logs);
      } else {
        // Not previously achieved: just persist the new achievedAmount/state.
        record.achieved = false;
        // keep streak & points as previous state (do not necessarily force 0)
        final previous = await repo.getPreviousRecord(record.habitId, record.periodStart);
        if (previous != null && previous.achieved) {
          // restore baseline streak/points (no deduction)
          record.streakCount = previous.streakCount;
          record.points = previous.points;
        } else {
          record.streakCount = 0;
          record.points = 0;
        }

        await repo.upsertRecord(record);
        currentRecords[record.habitId] = record;
        currentRecords.refresh();
      }

      return;
    }

    // ACHIEVED case: mark achieved if not already and award points
    final bool wasAlreadyAchieved = record.achieved;

    if (!wasAlreadyAchieved && record.achievedAmount >= target) {
      record.achieved = true;

      final last = await repo.getPreviousRecord(record.habitId, record.periodStart);
      if (last != null && last.achieved) {
        record.streakCount = last.streakCount + 1;
      } else {
        record.streakCount = 1;
      }

      // points logic (adjust to your policy)
      record.points = 100 * record.streakCount; // you had 100 × streak

      await repo.upsertRecord(record);
      currentRecords[record.habitId] = record;
      currentRecords.refresh();

      // Award points and log
      await _addGameLog(record, points: record.points);
    } else {
      // No change in achievement state, just persist any changes
      await repo.upsertRecord(record);
      currentRecords[record.habitId] = record;
      currentRecords.refresh();
    }

    // Re-check achievements (keeps totals consistent)
    final currentTotal = gameController.totalPoints.value;
    await gameController.checkForAchievements(gameController.currentStreak, currentTotal);
  }



//most recent version of finalizeRecord commented out
//   Future<void> finalizeRecord(HabitRecord record, int target, {bool revoke = false}) async {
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
// final currentTotal = gameController.totalPoints.value;
// await gameController.checkForAchievements(gameController.currentStreak, currentTotal);
// }

  // Future<void> finalizeRecord(HabitRecord record, int target, {bool revoke = false}) async {
  //   final gameController = Get.find<GameController>();
  //   final repo = this.repo; // keep using injected repo
  //   final gameRepo = GameRepository();
  //
  //   // Debug
  //   print('finalizeRecord(): habit=${record.habitTitle ?? record.habitId} '
  //       'achievedAmount=${record.achievedAmount} target=$target revoke=$revoke '
  //       'wasAchieved=${record.achieved} streak=${record.streakCount} points=${record.points}');
  //
  //   // CASE A: revoke OR achievedAmount dropped below target -> handle un-achievement
  //   if (revoke || record.achievedAmount < target) {
  //     // Only perform deduction/logging if this record was previously marked achieved and had points
  //     if (record.achieved && (record.points ?? 0) > 0) {
  //       final int removedPoints = record.points;
  //       print('finalizeRecord(): revoking previously awarded points ($removedPoints)');
  //
  //       // Reset achievement state for this record
  //       record.achieved = false;
  //       record.achievedAmount = min(record.achievedAmount, target - 1); // ensure below target
  //       record.streakCount = 0;
  //       record.points = 0;
  //
  //       // Persist record
  //       await repo.upsertRecord(record);
  //       currentRecords[record.habitId] = record;
  //       currentRecords.refresh();
  //
  //       // Deduct from total points and add a negative log
  //       gameController.totalPoints.value = max(0, gameController.totalPoints.value - removedPoints);
  //
  //       final revokeLog = GameLog(
  //         id: '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(999999)}',
  //         date: DateTime.now(),
  //         source: 'habit_revoke:${record.id}',
  //         points: -removedPoints,
  //         habitTitle: record.habitTitle,
  //         iconCode: record.habitIconCode,
  //         iconFontFamily: record.habitIconFontFamily,
  //       );
  //
  //       gameController.logs.add(revokeLog);
  //       await gameRepo.saveLogs(gameController.logs);
  //
  //     } else {
  //       // Not previously achieved -> just persist the updated achievedAmount (already < target)
  //       await repo.upsertRecord(record);
  //       currentRecords[record.habitId] = record;
  //       currentRecords.refresh();
  //     }
  //
  //     return; // done for revoke/uncomplete
  //   }
  //
  //   // CASE B: achievedAmount >= target --> achievement branch
  //   final bool wasAlreadyAchieved = record.achieved;
  //
  //   // If already achieved, keep existing streak/points but ensure they're consistent with previous record
  //   if (wasAlreadyAchieved) {
  //     // Confirm/repair streak consistency if needed (useful if previous record changed)
  //     final last = await repo.getPreviousRecord(record.habitId, record.periodStart);
  //     int desiredStreak = 1;
  //     if (last != null && last.achieved) {
  //       desiredStreak = last.streakCount + 1;
  //     }
  //
  //     // Avoid reducing the visible streak; prefer the existing streak if it is already larger.
  //     if (record.streakCount < desiredStreak) {
  //       record.streakCount = desiredStreak;
  //       record.points = 100 * record.streakCount; // use your points formula
  //       await repo.upsertRecord(record);
  //       currentRecords[record.habitId] = record;
  //       currentRecords.refresh();
  //     } else {
  //       // Already correct — just ensure persisted
  //       await repo.upsertRecord(record);
  //       currentRecords[record.habitId] = record;
  //       currentRecords.refresh();
  //     }
  //
  //     // No change to gameController.totalPoints because points were already awarded earlier
  //     print('finalizeRecord(): record already achieved; keeping streak=${record.streakCount}, points=${record.points}');
  //     return;
  //   }
  //
  //   // Not previously achieved -> mark as achieved, compute streak, award points and log
  //   if (!wasAlreadyAchieved && record.achievedAmount >= target) {
  //     record.achieved = true;
  //
  //     // check the previous record for streak continuation
  //     final last = await repo.getPreviousRecord(record.habitId, record.periodStart);
  //     if (last != null && last.achieved) {
  //       record.streakCount = last.streakCount + 1;
  //     } else {
  //       record.streakCount = 1;
  //     }
  //
  //     // Calculate points (adjust multiplier as you want)
  //     record.points = 100 * record.streakCount;
  //
  //     // Persist and update caches
  //     await repo.upsertRecord(record);
  //     currentRecords[record.habitId] = record;
  //     currentRecords.refresh();
  //
  //     // Add to GameLog and increase total points
  //     await _addGameLog(record, points: record.points);
  //
  //     print('finalizeRecord(): new achievement -> streak=${record.streakCount}, points=${record.points}');
  //     return;
  //   }
  //
  //   // Fallback: persist any changes (should rarely reach here)
  //   await repo.upsertRecord(record);
  //   currentRecords[record.habitId] = record;
  //   currentRecords.refresh();
  // }


// ---

_addGameLog(HabitRecord record, {Habit? habit, required int points}) async {
  final gameController = Get.find<GameController>();
  final GameRepository repo = GameRepository();

  final log = GameLog(
    id: '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(999999)}',
    date: DateTime.now(),
    source: 'habit:${record.id}',
    points: points, // POINTS ARE POSITIVE HERE
    habitTitle: record.habitTitle,
    iconCode: record.habitIconCode,
    iconFontFamily: record.habitIconFontFamily,
    //iconCode: habit?.iconCode,
    //iconFontFamily: habit?.iconFontFamily ?? 'MaterialIcons',
    assetPath: habit?.iconCode == null 
        ? habit?.iconFontFamily ?? 'AppImages.pngGoldCoin' // Using string literal as placeholder
        : null,
  );
  
  //print('*** ACHIEVEMENT ACTION: Awarding $points points ***'); // 👈 ADDED DEBUG

  gameController.logs.add(log);
  await repo.saveLogs(gameController.logs);

  gameController.totalPoints.value += points;
}



/// Delete a single habit by its ID
Future<void> deleteHabit(String habitId) async {
  try {
    await repo.deleteHabit(habitId); // remove from storage
    habits.removeWhere((h) => h.id == habitId);
    currentRecords.remove(habitId);
    inputTargetAmountCtrl[habitId]?.dispose();
    inputTargetAmountCtrl.remove(habitId);
    await notificationService.cancelHabitReminder(habitId);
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

