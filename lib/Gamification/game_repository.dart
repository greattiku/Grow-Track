import 'package:hive/hive.dart';
import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/daily_claim.dart';
import 'dart:convert';

import 'package:smart_habit_tracker/Gamification/game_log.dart';
import 'package:smart_habit_tracker/Gamification/game_model.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';


// class GameRepository {
//   static const String _boxName = 'gameBox';
//   static const String _logsKey = 'gameLogs';
//   static const String _dailyClaimKey = 'dailyClaim';
//   static const String _badgesKey = 'badges';
//   static const String _milestonesKey = 'milestones';
//   static const String _gameModelKey = 'gameModel';

//   Future<Box> _openBox() async => await Hive.openBox(_boxName);

//   // Logs
//   Future<void> saveLogs(List<GameLog> logs) async {
//     final box = await _openBox();
//     final jsonList = logs.map((e) => e.toJson()).toList();
//     await box.put(_logsKey, jsonEncode(jsonList));
//   }

//   Future<List<GameLog>> loadLogs() async {
//     final box = await _openBox();
//     final raw = box.get(_logsKey, defaultValue: '[]') as String;
//     final List<dynamic> decoded = jsonDecode(raw);
//     return decoded.map((e) => GameLog.fromJson(e as Map<String, dynamic>)).toList();
//   }

//   // Daily claim
//   Future<void> saveDailyClaim(DailyClaim claim) async {
//     final box = await _openBox();
//     await box.put(_dailyClaimKey, jsonEncode(claim.toJson()));
//   }

//   Future<DailyClaim?> loadDailyClaim() async {
//     final box = await _openBox();
//       final raw = box.get(_dailyClaimKey, defaultValue: null) as String?;
//     if (raw == null) return null;
//     return DailyClaim.fromJson(jsonDecode(raw) as Map<String, dynamic>);
//   }

//   // Badges
//   Future<void> saveBadges(List<GameBadge> badges) async {
//     final box = await _openBox();
//     final jsonList = badges.map((b) => b.toJson()).toList();
//     await box.put(_badgesKey, jsonEncode(jsonList));
//   }

//   Future<List<GameBadge>> loadBadges() async {
//     final box = await _openBox();
//     final raw = box.get(_badgesKey, defaultValue: '[]') as String;
//     final List<dynamic> decoded = jsonDecode(raw);
//     return decoded.map((e) => GameBadge.fromJson(e as Map<String, dynamic>)).toList();
   
//   }
// //   Future<List<GameBadge>> loadBadges() async {
// //   final box = await Hive.openBox<String>(_boxName);
// //   final raw = box.get(_badgesKey, defaultValue: '[]') as String;
// //   return (jsonDecode(raw) as List)
// //       .map((e) => GameBadge.fromJson(e as Map<String, dynamic>))
// //       .toList();
// // }


//   // Milestones
//   Future<void> saveMilestones(List<Milestone> milestones) async {
//     final box = await _openBox();
//     final jsonList = milestones.map((m) => m.toJson()).toList();
//     await box.put(_milestonesKey, jsonEncode(jsonList));
//   }

//   Future<List<Milestone>> loadMilestones() async {
//     final box = await _openBox();
//     final raw = box.get(_milestonesKey, defaultValue: '[]') as String;
//     final List<dynamic> decoded = jsonDecode(raw);
//     return decoded.map((e) => Milestone.fromJson(e as Map<String, dynamic>)).toList();
//   }

//   // GameModel (totals)
//   Future<void> saveGameModel(GameModel model) async {
//     final box = await _openBox();
//     await box.put(_gameModelKey, jsonEncode(model.toJson()));
//   }

//   Future<GameModel> loadGameModel() async {
//     final box = await _openBox();
//     final raw = box.get(_gameModelKey);
//     if (raw == null) return GameModel(totalPoints: 0, longestStreak: 0);
//     return GameModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
//   }
// }


// game_repository.dart
import 'package:hive/hive.dart';
import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/daily_claim.dart';
import 'dart:convert';
import 'package:smart_habit_tracker/Gamification/game_log.dart';
import 'package:smart_habit_tracker/Gamification/game_model.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';
import 'package:smart_habit_tracker/utils/app_constant.dart'; // Import AppConstants

class GameRepository {
  static const String _boxName = 'gameBox';
  static const String _logsKey = 'gameLogs';
  static const String _dailyClaimKey = 'dailyClaim';
  static const String _badgesKey = 'badges';
  static const String _milestonesKey = 'milestones';
  static const String _gameModelKey = 'gameModel';

  Future<Box> _openBox() async => await Hive.openBox(_boxName);

  // Logs
  Future<void> saveLogs(List<GameLog> logs) async {
    final box = await _openBox();
    final jsonList = logs.map((e) => e.toJson()).toList();
    await box.put(_logsKey, jsonEncode(jsonList));
  }

  Future<List<GameLog>> loadLogs() async {
    final box = await _openBox();
    final raw = box.get(_logsKey, defaultValue: '[]') as String;
    final List<dynamic> decoded = jsonDecode(raw);
    return decoded.map((e) => GameLog.fromJson(e as Map<String, dynamic>)).toList();
  }

  // Daily claim
  Future<void> saveDailyClaim(DailyClaim claim) async {
    final box = await _openBox();
    await box.put(_dailyClaimKey, jsonEncode(claim.toJson()));
  }

  Future<DailyClaim?> loadDailyClaim() async {
    final box = await _openBox();
    final raw = box.get(_dailyClaimKey, defaultValue: null) as String?;
    if (raw == null) return null;
    return DailyClaim.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  // Badges
  Future<void> saveBadges(List<GameBadge> badges) async {
    final box = await _openBox();
    final jsonList = badges.map((b) => b.toJson()).toList();
    await box.put(_badgesKey, jsonEncode(jsonList));
  }

  Future<List<GameBadge>> loadBadges() async {
    final box = await _openBox();
    final raw = box.get(_badgesKey, defaultValue: null) as String?;

    if (raw == null || raw == '[]') {
      // If nothing is saved, save and return the initial list
      await saveBadges(AppConstants.initialBadges);
      return AppConstants.initialBadges;
    }

    final List<dynamic> decoded = jsonDecode(raw);
    return decoded.map((e) => GameBadge.fromJson(e as Map<String, dynamic>)).toList();
  }

  // Milestones
  Future<void> saveMilestones(List<Milestone> milestones) async {
    final box = await _openBox();
    final jsonList = milestones.map((m) => m.toJson()).toList();
    await box.put(_milestonesKey, jsonEncode(jsonList));
  }

  Future<List<Milestone>> loadMilestones() async {
    final box = await _openBox();
    final raw = box.get(_milestonesKey, defaultValue: null) as String?;

    if (raw == null || raw == '[]') {
      // If nothing is saved, save and return the initial list
      await saveMilestones(AppConstants.initialMilestones);
      return AppConstants.initialMilestones;
    }

    final List<dynamic> decoded = jsonDecode(raw);
    return decoded.map((e) => Milestone.fromJson(e as Map<String, dynamic>)).toList();
  }

  // GameModel (totals)
  Future<void> saveGameModel(GameModel model) async {
    final box = await _openBox();
    await box.put(_gameModelKey, jsonEncode(model.toJson()));
  }

  Future<GameModel> loadGameModel() async {
    final box = await _openBox();
    final raw = box.get(_gameModelKey) as String?;
    if (raw == null) return GameModel(totalPoints: 0, longestStreak: 0);
    return GameModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }
}