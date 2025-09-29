import 'package:smart_habit_tracker/Habits/habit_model.dart';
import 'package:uuid/uuid.dart';

class HabitRecord {
  final String id;
  final String habitId;
  final DateTime periodStart;
  int achievedAmount; // mutable
  bool achieved;      // mutable
  int streakCount;
  int points;
  // ✅ extra fields from Habit
  String? habitTitle;
  int? habitIconCode;
  String? habitIconFontFamily;

  HabitRecord({
    String? id,
    required this.habitId,
    required this.periodStart,
    this.achievedAmount = 0,
    this.achieved = false,
    this.streakCount = 0,
    this.points = 0,
    this.habitTitle,
    this.habitIconCode,
    this.habitIconFontFamily,
  }):  id = id?? const Uuid().v4();

  /// Convert HabitRecord → JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'habitId': habitId,
      'periodStart': periodStart.toIso8601String(),
      'achievedAmount': achievedAmount,
      'achieved': achieved,
      'streakCount': streakCount,
      'points': points,
      'habitTitle': habitTitle,
      'habitIconCode': habitIconCode,
      'habitIconFontFamily': habitIconFontFamily,
    };
  }

  /// Convert JSON → HabitRecord
  factory HabitRecord.fromJson(Map<String, dynamic> json) {
    return HabitRecord(
      id: json['id'],
      habitId: json['habitId'],
      periodStart: DateTime.parse(json['periodStart']),
      achievedAmount: json['achievedAmount'] ?? 0,
      achieved: json['achieved'] ?? false,
      streakCount: (json['streakCount'] as int?) ?? 0,
      points: (json['points'] as int?) ?? 0,
      habitTitle: json['habitTitle'],
      habitIconCode: json['habitIconCode'],
      habitIconFontFamily: json['habitIconFontFamily'],
    );
  }
}
