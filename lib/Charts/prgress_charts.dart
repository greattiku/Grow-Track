class ProgressChartData {
  final DateTime date;
  final bool isDone;

  ProgressChartData({required this.date, required this.isDone});

  factory ProgressChartData.fromJson(Map<String, dynamic> json) =>
      ProgressChartData(
        date: DateTime.parse(json['date']),
        isDone: json['isDone'] ?? false,
      );

  Map<String, dynamic> toJson() => {
    "date": date.toIso8601String(),
    "isDone": isDone,
  };
}

/// === STREAK CHART DATA ===
