class StreakChartData {
  final DateTime date;
  final int streakValue;

  StreakChartData({required this.date, required this.streakValue});

  factory StreakChartData.fromJson(Map<String, dynamic> json) =>
      StreakChartData(
        date: DateTime.parse(json['date']),
        streakValue: json['streakValue'],
      );

  Map<String, dynamic> toJson() => {
    "date": date.toIso8601String(),
    "streakValue": streakValue,
  };
}
