import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_habit_tracker/Habits/models/habit_log.dart';
import '../models/habit_model.dart';


class HabitRepository {
  final Box _habitBox;
  final Box _habitRecordBox;

  HabitRepository(this._habitBox, this._habitRecordBox);

  /// Get all habits
  List<Habit> getAllHabits() {
    return _habitBox.values.map((element) =>
        Habit.fromJson(Map<String, dynamic>.from(element))).toList();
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
  List<HabitRecord> recordsForHabit(String habitId) {
    return _habitRecordBox.values.map((element) =>
        HabitRecord.fromJson(Map<String, dynamic>.from(element)))
        .where((record) => record.id == habitId).toList();
  }

  Future<HabitRecord> upsertRecord(HabitRecord record) async{
    await _habitRecordBox.put(record.id, record.toJson());
    return record;
  }

  Future<void> resetRecordForPeriod(String recordId) async{
    final record = _habitRecordBox.get(recordId);
    if(record != null){
      record.achievedAmount = 0;
      record.achieved =  false;
      await _habitRecordBox.put(recordId, record.toJson());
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