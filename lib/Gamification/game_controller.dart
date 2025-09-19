import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/daily_claim.dart';
import 'package:smart_habit_tracker/Gamification/daily_claim_screen.dart';
import 'package:smart_habit_tracker/Gamification/daily_service.dart';
import 'package:smart_habit_tracker/Gamification/game_log.dart';
import 'dart:math';

import 'package:smart_habit_tracker/Gamification/game_repository.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';
import 'package:smart_habit_tracker/utils/app_constant.dart';
import 'package:smart_habit_tracker/utils/images.dart';




class GameController extends GetxController {
  final GameRepository _repo = GameRepository();

  final dailyClaim = Rx<DailyClaim?>(null);
  final logs = <GameLog>[].obs;
 // reactive lists for badges and milestones
  final badges = <GameBadge>[].obs;
  final milestones = <Milestone>[].obs;

  final totalPoints = 0.obs;
  final unlockedBadges = <String>[].obs;

  @override
  void onInit() {
    super.onInit();

    _loadFromRepo();
  }

  // Future<void> _loadFromRepo() async {
  //   dailyClaim.value = await _repo.loadDailyClaim();
  //   logs.assignAll(await _repo.loadLogs());
  //   _recalculateTotals();
  // //  await _syncUnlocks();
  // }
  Future<void> _loadFromRepo() async {
  dailyClaim.value = await _repo.loadDailyClaim();
  logs.assignAll(await _repo.loadLogs());

  final savedBadges = await _repo.loadBadges();
  final savedMilestones = await _repo.loadMilestones();

  if (savedBadges.isNotEmpty) {
    badges.assignAll(savedBadges);
  } else {
    badges.assignAll(AppConstants.initialBadges);
  }

  if (savedMilestones.isNotEmpty) {
    milestones.assignAll(savedMilestones);
  } else {
    milestones.assignAll(AppConstants.initialMilestones);
  }

  _recalculateTotals();
}



 // ------------------- Computed getters -------------------

  /// ✅ Total points (all-time balance)
  int get totalPointBalance => totalPoints.value;

  /// ✅ Points earned today
  int get todayPoints {
    final now = DateTime.now();
    final todayKey = '${now.year}-${now.month}-${now.day}';
    return logs
        .where((log) {
          final d = log.date;
          if (d == null) return false;
          final key = '${d.year}-${d.month}-${d.day}';
          return key == todayKey;
        })
        .fold(0, (sum, log) => sum + (log.points ?? 0));
  }

  /// ✅ Current streak (from dailyClaim)
  int get currentStreak => dailyClaim.value?.consecutiveDays ?? 0;

  /// ✅ Best streak (max streak ever)
  int get bestStreak {
    int best = 0;
    int current = 0;

    // Sort logs chronologically
    final sorted = logs.where((l) => l.source == 'daily_claim').toList()
      ..sort((a, b) => a.date!.compareTo(b.date!));

    DateTime? prevDay;

    for (var log in sorted) {
      final day = DateTime(log.date!.year, log.date!.month, log.date!.day);
      if (prevDay == null) {
        current = 1;
      } else {
        final diff = day.difference(prevDay).inDays;
        if (diff == 1) {
          current += 1;
        } else {
          current = 1;
        }
      }
      if (current > best) best = current;
      prevDay = day;
    }

    return best;
  }





  // ------------------- Claim daily reward -------------------
  Future<void> claimDaily() async {
    final now = DateTime.now();
    final todayMidnight = DateTime(now.year, now.month, now.day);
    final prev = dailyClaim.value;

    // already claimed today?
    if (prev != null && prev.lastClaimedAt != null) {
      final lastMid = DateTime(
        prev.lastClaimedAt!.year,
        prev.lastClaimedAt!.month,
        prev.lastClaimedAt!.day,
      );
      if (lastMid == todayMidnight) {
        throw Exception('Already claimed today');
      }
    }

    int newConsecutive = 1;
    DateTime? newFirstClaimDate;

    if (prev == null || prev.lastClaimedAt == null) {
      // first ever claim
      newConsecutive = 1;
      newFirstClaimDate = todayMidnight;
    } else {
      final lastMid = DateTime(
        prev.lastClaimedAt!.year,
        prev.lastClaimedAt!.month,
        prev.lastClaimedAt!.day,
      );
      final diffDays = todayMidnight.difference(lastMid).inDays;

      if (diffDays == 1) {
        // consecutive claim
        newConsecutive = (prev.consecutiveDays ?? prev.currentDay ?? 0) + 1;
        final weekCount = ((newConsecutive - 1) % 7) + 1;

        // if weekCount == 1, new visible week cycle started
        if (weekCount == 1) {
          newFirstClaimDate = todayMidnight;
        } else {
          newFirstClaimDate = prev.firstClaimDate ?? todayMidnight;
        }
      } else {
        // missed → reset
        newConsecutive = 1;
        newFirstClaimDate = todayMidnight;
      }
    }

    final newWeekCount = ((newConsecutive - 1) % 7) + 1;

    final updated = (prev ?? DailyClaim()).copyWith(
      consecutiveDays: newConsecutive,
      currentDay: newWeekCount,
      lastClaimedAt: todayMidnight,
      totalPoints: (prev?.totalPoints ?? 0) + DailyClaimService.rewardPerDay,
      firstClaimDate: newFirstClaimDate,
    );
checkForAchievements(updated.consecutiveDays ?? 0, totalPoints.value);
    dailyClaim.value = updated;
    await _repo.saveDailyClaim(updated);

    // create a log entry
    final log = GameLog(
      id: _generateId(),
      date: now,
      source: 'daily_claim',
      points: DailyClaimService.rewardPerDay,
    );
    logs.add(log);
    await _repo.saveLogs(logs);

    _recalculateTotals();
   // await _syncUnlocks();
  }

  // ------------------- Helpers -------------------
  String _generateId() {
    final random = Random();
    return '${DateTime.now().millisecondsSinceEpoch}_${random.nextInt(999999)}';
  }

  void _recalculateTotals() {
    totalPoints.value = logs.fold(0, (sum, l) => sum + (l.points ?? 0));
  }

  

  // ------------------- Week check for UI -------------------
  List<bool> weekChecked() {
    // returns [Sun, Mon, Tue, Wed, Thu, Fri, Sat]
    final now = DateTime.now();
    final todayIndex = now.weekday % 7; // Sun=0 … Sat=6
    final sunday = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: todayIndex));
    final saturday = sunday.add(const Duration(days: 6));

    final claimedKeys = <String>{};
    for (final g in logs) {
      if (g.source == 'daily_claim' && g.date != null) {
        final d = DateTime(g.date!.year, g.date!.month, g.date!.day);
        if (!d.isBefore(sunday) && !d.isAfter(saturday)) {
          claimedKeys.add('${d.year}-${d.month}-${d.day}');
        }
      }
    }

    return List.generate(7, (i) {
      final day = sunday.add(Duration(days: i));
      final key = '${day.year}-${day.month}-${day.day}';
      return claimedKeys.contains(key);
    });
  }  

// void checkForAchievements(int currentStreak, int totalPoints) async {
//   final now = DateTime.now();

//  //🔹 Check badges (streak-based)
//     for (var badge in badges) { // Use the reactive badges list
//       if (!badge.unlocked && currentStreak  >= (badge.requiredStreak ?? 0)) {
//         badge.unlocked = true;
//         badge.unlockedTime = now;

//         // ✅ Add 100 points for unlocking badge
//         final log = GameLog(
//           id: _generateId(),
//           date: now,
//           source: 'badge_unlock',
//           points: 100,
//         );
//         logs.add(log);
//         await _repo.saveLogs(logs);

//         // ✅ Persist the updated badges list
//         await _repo.saveBadges(badges.toList());

//         _recalculateTotals();

//         await Get.dialog(
//           AchievementOverlay(
//             title: "New Badge Unlocked!",
//             message: badge.title ?? '',
//             animatedSvg: badge.iconPath ?? '',
//             secondarySvg: AppImages.pngGoldCoin,
//             points: 100,
//           ),
//           barrierDismissible: false,
//         );
//       }
//     }

//     // 🔹 Check milestones (points-based)
//     for (var milestone in milestones) { // Use the reactive milestones list
//       if (!milestone.unlocked && totalPoints >= (milestone.requiredPoints ?? 0)) {
//         milestone.unlocked = true;
//         milestone.unlockedTime = now;
        
//         // ✅ Add 100 points for unlocking milestone
//         final log = GameLog(
//           id: _generateId(),
//           date: now,
//           source: 'milestone_unlock',
//           points: 100,
//         );
//         logs.add(log);
//         await _repo.saveLogs(logs);
        
//         // ✅ Persist the updated milestones list
//         await _repo.saveMilestones(milestones.toList());

//         _recalculateTotals();

//         await Get.dialog(
//           AchievementOverlay(
//             title: "New Milestone Unlocked!",
//             message: milestone.title ?? '',
//             animatedSvg: milestone.iconPath ?? '',
//             secondarySvg: AppImages.pngGoldCoin,
//             points: 100,
//           ),
//           barrierDismissible: false,
//         );
//       }
//     }
// }

Future<void> checkForAchievements(int currentStreak, int totalPoints) async {
  final now = DateTime.now();
  bool badgesUpdated = false;
  bool milestonesUpdated = false;

  // 🔹 Badges
  for (var badge in badges) {
    if (!badge.unlocked && currentStreak >= (badge.requiredStreak ?? 0)) {
      badge.unlocked = true;
      badge.unlockedTime = now;
      badgesUpdated = true;

      final log = GameLog(
        id: _generateId(),
        date: now,
        source: 'badge_unlock:${badge.id}',
        points: 100,
      );
      logs.add(log);

      await Get.dialog(
        AchievementOverlay(
          title: "New Badge Unlocked!",
          message: badge.title ?? '',
          animatedSvg: badge.iconPath ?? '',
          secondarySvg: AppImages.pngGoldCoin,
          points: 100,
        ),
        barrierDismissible: false,
      );
    }
  }

  // 🔹 Milestones
  for (var milestone in milestones) {
    if (!milestone.unlocked &&
        totalPoints >= (milestone.requiredPoints ?? 0)) {
      milestone.unlocked = true;
      milestone.unlockedTime = now;
      milestonesUpdated = true;

      final log = GameLog(
        id: _generateId(),
        date: now,
        source: 'milestone_unlock:${milestone.id}',
        points: 100,
      );
      logs.add(log);

      await Get.dialog(
        AchievementOverlay(
          title: "New Milestone Unlocked!",
          message: milestone.title ?? '',
          animatedSvg: milestone.iconPath ?? '',
          secondarySvg: AppImages.pngGoldCoin,
          points: 100,
        ),
        barrierDismissible: false,
      );
    }
  }

  // 🔹 Persist everything at once
  if (badgesUpdated) await _repo.saveBadges(badges.toList());
  if (milestonesUpdated) await _repo.saveMilestones(milestones.toList());
  if (badgesUpdated || milestonesUpdated) {
    await _repo.saveLogs(logs);
    _recalculateTotals();
  }
}


// game_controller.dart



}


extension GameControllerStats on GameController {
  /// Points earned today
  int get todayPoints {
    final now = DateTime.now();
    return logs
        .where((g) =>
            g.date != null &&
            g.date!.year == now.year &&
            g.date!.month == now.month &&
            g.date!.day == now.day)
        .fold(0, (sum, g) => sum + (g.points ?? 0));
  }

  /// Points earned yesterday
  int get yesterdayPoints {
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    return logs
        .where((g) =>
            g.date != null &&
            g.date!.year == yesterday.year &&
            g.date!.month == yesterday.month &&
            g.date!.day == yesterday.day)
        .fold(0, (sum, g) => sum + (g.points ?? 0));
  }

  /// Total points for the current week (Sunday–Saturday)
  int get weeklyPoints {
    final now = DateTime.now();
    final sunday = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday % 7));
    final saturday = sunday.add(const Duration(days: 6));

    return logs
        .where((g) =>
            g.date != null &&
            !g.date!.isBefore(sunday) &&
            !g.date!.isAfter(saturday))
        .fold(0, (sum, g) => sum + (g.points ?? 0));
  }

  /// Active days this week (days where at least 1 log exists)
  int get weeklyActiveDays {
    final now = DateTime.now();
    final sunday = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday % 7));
    final saturday = sunday.add(const Duration(days: 6));

    final activeDays = <String>{};
    for (final g in logs) {
      if (g.date != null &&
          !g.date!.isBefore(sunday) &&
          !g.date!.isAfter(saturday)) {
        activeDays.add('${g.date!.year}-${g.date!.month}-${g.date!.day}');
      }
    }
    return activeDays.length;
  }

  /// Remaining days to complete a perfect week (7/7 streak)
  int get daysLeftForPerfectWeek => 7 - weeklyActiveDays;

  /// Best streak so far (from DailyClaim model)
  int get bestStreak => dailyClaim.value?.consecutiveDays ?? 0;

  /// Current streak
  int get currentStreak => dailyClaim.value?.consecutiveDays ?? 0;
}
