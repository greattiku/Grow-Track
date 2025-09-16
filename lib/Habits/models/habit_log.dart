import 'package:uuid/uuid.dart';

class HabitRecord {
  final String id;
  final String habitId;
  final DateTime periodStart;
  int achievedAmount; // mutable
  bool achieved;      // mutable
  int streakCount;
  int points;

  HabitRecord({
    String? id,
    required this.habitId,
    required this.periodStart,
    this.achievedAmount = 0,
    this.achieved = false,
    this.streakCount = 0,
    this.points = 0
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
      'points': points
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
    );
  }
}
