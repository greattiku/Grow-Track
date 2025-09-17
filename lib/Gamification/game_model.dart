import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/game_log.dart';

// class Gamification {
//   final String id;
//   final String habitId;
//   int totalPoints;
//   int currentStreak;
//   int longestStreak;
//   final List<Badge> badges;
//   final List<GameLog> history;

//   Gamification({
//     required this.id,
//     required this.habitId,
//     this.totalPoints = 0,
//     this.currentStreak = 0,
//     this.longestStreak = 0,
//     this.badges = const [],
//     this.history = const [],
//   });

//   factory Gamification.fromJson(Map<String, dynamic> json) => Gamification(
//     id: json['id'],
//     habitId: json['habitId'],
//     totalPoints: json['totalPoints'] ?? 0,
//     currentStreak: json['currentStreak'] ?? 0,
//     longestStreak: json['longestStreak'] ?? 0,
//     badges:
//         (json['badges'] as List<dynamic>?)
//             ?.map((b) => Badge.fromJson(b))
//             .toList() ??
//         [],
//     history:
//         (json['history'] as List<dynamic>?)
//             ?.map((h) => GameLog.fromJson(h))
//             .toList() ??
//         [],
//   );

//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "habitId": habitId,
//     "totalPoints": totalPoints,
//     "currentStreak": currentStreak,
//     "longestStreak": longestStreak,
//     "badges": badges.map((b) => b.toJson()).toList(),
//     "history": history.map((h) => h.toJson()).toList(),
//   };
// }

/// === BADGE ===

/// === GAME LOG ===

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
