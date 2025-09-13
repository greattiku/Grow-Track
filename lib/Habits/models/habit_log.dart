import 'package:uuid/uuid.dart';

class HabitRecord {
  final String id;
  final String habitId;
  final DateTime periodStart;
  final DateTime periodEnd;
  final int achievedAmount;
  final bool achieved;

  HabitRecord({
    String? id,
    required this.habitId,
    required this.periodStart,
    required this.periodEnd,
    this.achievedAmount = 0,
    this.achieved = false,
  }):  id = id?? const Uuid().v4();

  /// Convert HabitRecord → JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'habitId': habitId,
      'periodStart': periodStart.toIso8601String(),
      'periodEnd': periodEnd.toIso8601String(),
      'achievedAmount': achievedAmount,
      'achieved': achieved,
    };
  }

  /// Convert JSON → HabitRecord
  factory HabitRecord.fromJson(Map<String, dynamic> json) {
    return HabitRecord(
      id: json['id'],
      habitId: json['habitId'],
      periodStart: DateTime.parse(json['periodStart']),
      periodEnd: DateTime.parse(json['periodEnd']),
      achievedAmount: json['achievedAmount'] ?? 0,
      achieved: json['achieved'] ?? false,
    );
  }
}
