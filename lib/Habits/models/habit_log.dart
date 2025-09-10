
class HabitLog {
  final String habitId;
  final DateTime date;
  final bool isDone;

  HabitLog({required this.habitId, required this.date, required this.isDone});

  factory HabitLog.fromJson(Map<String, dynamic> json) => HabitLog(
    habitId: json['habitId'],
    date: DateTime.parse(json['date']),
    isDone: json['isDone'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    "habitId": habitId,
    "date": date.toIso8601String(),
    "isDone": isDone,
  };
}
