class GameLog {
  final String habitId;
  final DateTime date;
  final int pointsEarned;
  final int streakAtThatDay;

  GameLog({
    required this.habitId,
    required this.date,
    required this.pointsEarned,
    required this.streakAtThatDay,
  });

  factory GameLog.fromJson(Map<String, dynamic> json) => GameLog(
    habitId: json['habitId'],
    date: DateTime.parse(json['date']),
    pointsEarned: json['pointsEarned'],
    streakAtThatDay: json['streakAtThatDay'],
  );

  Map<String, dynamic> toJson() => {
    "habitId": habitId,
    "date": date.toIso8601String(),
    "pointsEarned": pointsEarned,
    "streakAtThatDay": streakAtThatDay,
  };
}
