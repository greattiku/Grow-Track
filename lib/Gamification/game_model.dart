

class GameModel {
  int totalPoints;
  int longestStreak;

  GameModel({required this.totalPoints, required this.longestStreak});

  factory GameModel.fromJson(Map<String, dynamic> json) => GameModel(
        totalPoints: json['totalPoints'] as int? ?? 0,
        longestStreak: json['longestStreak'] as int? ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'totalPoints': totalPoints,
        'longestStreak': longestStreak,
      };
}
