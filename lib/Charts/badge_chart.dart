class BadgeChartData {
  final DateTime unlockedAt;
  final String badgeTitle; // e.g. "7-Day Streak"
  final int streakValue; // milestone value (7, 14, 30…)

  BadgeChartData({
    required this.unlockedAt,
    required this.badgeTitle,
    required this.streakValue,
  });

  factory BadgeChartData.fromJson(Map<String, dynamic> json) => BadgeChartData(
    unlockedAt: DateTime.parse(json['unlockedAt']),
    badgeTitle: json['badgeTitle'],
    streakValue: json['streakValue'],
  );

  Map<String, dynamic> toJson() => {
    "unlockedAt": unlockedAt.toIso8601String(),
    "badgeTitle": badgeTitle,
    "streakValue": streakValue,
  };
}
