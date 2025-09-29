import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_habit_tracker/Gamification/game_log.dart';
import 'package:smart_habit_tracker/Gamification/game_repository.dart';
import 'package:smart_habit_tracker/Habits/models/habit_log.dart';
import '../models/habit_model.dart';


class HabitRepository {
  final Box _habitBox;
  final Box _habitRecordBox;

  HabitRepository(this._habitBox, this._habitRecordBox, );


  /// Get all habits
  List<Habit> getAllHabits() {
    return _habitBox.values.map((element) =>
        Habit.fromJson(Map<String, dynamic>.from(element))).toList();
  }

  ///Return *all current* records
  List<HabitRecord> getAllCurrentRecords() {
    return _habitRecordBox.values.map((element) =>
        HabitRecord.fromJson(Map<String, dynamic>.from(element))).toList();
  }

  /// Add a habit
  Future<void> addHabit(Habit habit) async {
    await _habitBox.put(habit.id, habit.toJson());
  }

  Future<void> updateHabit(Habit habit) async {
    if (_habitBox.containsKey(habit.id)) {
      // Overwrite the existing habit with the updated one
      await _habitBox.put(habit.id, habit.toJson());
    } else {
      throw Exception("Habit with id ${habit.id} does not exist");
    }
  }


  Habit? getById(String id){
    final data = _habitBox.get(id);
    if(data == null) return null;
    return Habit.fromJson(Map<String, dynamic>.from(data));
  }

  //Records
  // List<HabitRecord> recordsForHabit(String habitId) {
  //   return _habitRecordBox.values.map((element) =>
  //       HabitRecord.fromJson(Map<String, dynamic>.from(element)))
  //       .where((record) => record.habitId == habitId).toList();
  //       // .where((record) => record.id == habitId).toList();
  // }


  ///Insert or update a record
  Future<HabitRecord> upsertRecord(HabitRecord record) async{
    await _habitRecordBox.put(record.id, record.toJson());
    return record;
  }

  // Future<void> resetRecordForPeriod(String recordId) async{
  //   final record = _habitRecordBox.get(recordId);
  //   if(record != null){
  //     record.achievedAmount = 0;
  //     record.achieved =  false;
  //     await _habitRecordBox.put(recordId, record.toJson());
  //   }
  // }

  ///Get all records for one habit
// ✅ Corrected recordsForHabit
List<HabitRecord> recordsForHabit(String habitId) {
  return _habitRecordBox.values
      .map((element) => HabitRecord.fromJson(Map<String, dynamic>.from(element)))
      .where((record) => record.habitId == habitId)
      .toList();
}

  ///Reset record for a given ID (keep record, clear achievement)
// ✅ Corrected resetRecordForPeriod
Future<void> resetRecordForPeriod(String recordId) async {
  final data = _habitRecordBox.get(recordId);
  if (data != null) {
    final record = HabitRecord.fromJson(Map<String, dynamic>.from(data));
    record.achievedAmount = 0;
    record.achieved = false;
    await _habitRecordBox.put(recordId, record.toJson());
  }
}

 final Box gameBox = Hive.box('gameBox');
 Future<void> addGameLog(GameLog log) async {
  await gameBox.put(log.id, log.toJson());
  }

  List<GameLog> getAllLogs() {
    return gameBox.values
        .map((e) => GameLog.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }




  ///Find the *current active* record for habit at [now]
  Future<HabitRecord?> getCurrentRecordForHabit(String habitId, DateTime now) async {
    // Pull all records for this habit
    final allRecords = _habitRecordBox.values
        .whereType<Map>() // make sure only maps are processed
        .map((e) => HabitRecord.fromJson(Map<String, dynamic>.from(e)))
        .where((record) => record.habitId == habitId)
        .toList();

    if (allRecords.isEmpty) return null;

    // Look for the one that covers "now"
    for (final record in allRecords) {
      final periodEnd = _computePeriodEnd(record); // <-- we’ll define this helper
      if (now.isAfter(record.periodStart) && now.isBefore(periodEnd)) {
        return record;
      }
    }

    return null;
  }

  DateTime _computePeriodEnd(HabitRecord record) {
    // You need access to the habit’s frequency & reminderTime
    // So ideally you’d pass the Habit too, not just the record
    final habit = getById(record.habitId);
    if (habit == null) return record.periodStart;

    switch (habit.frequency) {
      case HabitFrequency.daily:
        return DateTime(
          record.periodStart.year,
          record.periodStart.month,
          record.periodStart.day,
          habit.reminderTime!.hour,
          habit.reminderTime!.minute,
        ).add(const Duration(days: 1));
      case HabitFrequency.weekly:
        return record.periodStart.add(const Duration(days: 7));
      case HabitFrequency.monthly:
        return DateTime(record.periodStart.year, record.periodStart.month + 1, record.periodStart.day);
    }
  }

  Future<HabitRecord?> getPreviousRecord(String habitId, DateTime currentStart) async {
    // Convert Hive box values back into HabitRecords
    final allRecords = _habitRecordBox.values
        .whereType<Map>() // ensures only maps are processed
        .map((element) => HabitRecord.fromJson(Map<String, dynamic>.from(element)))
        .where((record) => record.habitId == habitId)
        .toList();

    // Filter only records before the current one
    final previousRecords = allRecords
        .where((record) => record.periodStart.isBefore(currentStart))
        .toList();

    if (previousRecords.isEmpty) return null;

    // Sort descending by periodStart so the most recent one comes first
    previousRecords.sort((a, b) => b.periodStart.compareTo(a.periodStart));

    return previousRecords.first;
  }
  /// Update habit
  // Future<void> updateHabit(Habit habit) async {
  //   await _habitBox.put(habit.id, habit.toJson());
  // }

  /// Delete a habit
  Future<void> deleteHabit(String id) async {
    await _habitBox.delete(id);
  }

  Future<void> clearAllHabits() async => await _habitBox.clear();

  // /// Update a habit
  // Future<void> updateHabit(Habit habit) async {
  //   await habit.save();
  // }
}