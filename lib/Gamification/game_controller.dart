import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/daily_claim.dart';
import 'package:smart_habit_tracker/Gamification/daily_claim_screen.dart';
import 'package:smart_habit_tracker/Gamification/daily_service.dart';
import 'package:smart_habit_tracker/Gamification/game_log.dart';
import 'dart:math';

import 'package:smart_habit_tracker/Gamification/game_repository.dart';
import 'package:smart_habit_tracker/utils/app_constant.dart';




class GameController extends GetxController {
  final GameRepository _repo = GameRepository();

  final dailyClaim = Rx<DailyClaim?>(null);
  final logs = <GameLog>[].obs;

  final totalPoints = 0.obs;
  final unlockedBadges = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadFromRepo();
  }

  Future<void> _loadFromRepo() async {
    dailyClaim.value = await _repo.loadDailyClaim();
    logs.assignAll(await _repo.loadLogs());
    _recalculateTotals();
  //  await _syncUnlocks();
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

//   void checkForAchievements(int currentStreak, int totalPoints) {
//   // 🔹 Check badges (streak-based)
//   for (var badge in AppConstants.initialBadges) {
//     if (!badge.unlockedAt && currentStreak == badge.requiredStreak) {
//       badge.unlockedAt = true;

      
   
//   Get.dialog(
//     AchievementOverlay(
//       title: "Badge Unlocked!",
//       message: badge.title ?? '',
//       animatedSvg: badge.iconPath ?? '', // main badge animates
//      // secondarySvg: AppImages.pngGoldCoin, // appears later
//       points: 100,
//     ),
//     barrierDismissible: false,
//   );

//     }

//   }

//   // 🔹 Check milestones (points-based)
//   for (var milestone in AppConstants.initialMilestones) {
//     if (!milestone.unlockedAt && totalPoints == milestone.requiredPoints) {
//       milestone.unlockedAt = true;

    
//   Get.dialog(
//     AchievementOverlay(
//       title: "New Milestone Unlocked!",
//       message: milestone.title ?? '',
//       animatedSvg: milestone.iconPath ?? '', // main badge animates
//      // secondarySvg: AppImages.pngGoldCoin, // appears later
//       points: 100,
//     ),
//     barrierDismissible: false,
//   );

//     }
//   }
// }
void checkForAchievements(int currentStreak, int totalPoints) async {
  final now = DateTime.now();

  // 🔹 Check badges (streak-based)
  for (var badge in AppConstants.initialBadges) {
    if (!badge.unlockedAt && currentStreak == badge.requiredStreak) {
      badge.unlockedAt = true;

      // ✅ Add 100 points for unlocking badge
      final log = GameLog(
        id: _generateId(),
        date: now,
        source: 'badge_unlock',
        points: 100,
      );
      logs.add(log);
      await _repo.saveLogs(logs);
      _recalculateTotals();

      Get.dialog(
        AchievementOverlay(
          title: "Badge Unlocked!",
          message: badge.title ?? '',
          animatedSvg: badge.iconPath ?? '',
          points: 100, // show earned points
        ),
        barrierDismissible: false,
      );
    }
  }

  // 🔹 Check milestones (points-based)
  for (var milestone in AppConstants.initialMilestones) {
    if (!milestone.unlockedAt && totalPoints == milestone.requiredPoints) {
      milestone.unlockedAt = true;

      // ✅ Add 100 points for unlocking milestone
      final log = GameLog(
        id: _generateId(),
        date: now,
        source: 'milestone_unlock',
        points: 100,
      );
      logs.add(log);
      await _repo.saveLogs(logs);
      _recalculateTotals();

      Get.dialog(
        AchievementOverlay(
          title: "New Milestone Unlocked!",
          message: milestone.title ?? '',
          animatedSvg: milestone.iconPath ?? '',
          points: 100,
        ),
        barrierDismissible: false,
      );
    }
  }
}

}