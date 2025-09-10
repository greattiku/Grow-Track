/// === POINTS CHART DATA ===
class PointsChartData {
  final DateTime date; // the log date
  final int pointsEarned; // points from GameLog
  final int totalPoints; // running cumulative score

  PointsChartData({
    required this.date,
    required this.pointsEarned,
    required this.totalPoints,
  });

  factory PointsChartData.fromJson(Map<String, dynamic> json) =>
      PointsChartData(
        date: DateTime.parse(json['date']),
        pointsEarned: json['pointsEarned'],
        totalPoints: json['totalPoints'],
      );

  Map<String, dynamic> toJson() => {
    "date": date.toIso8601String(),
    "pointsEarned": pointsEarned,
    "totalPoints": totalPoints,
  };
}

/// === BADGE CHART DATA ===
