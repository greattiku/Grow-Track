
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
  // final GameRepository _repo = GameRepository();
//  final GameRepository _repo;

//   GameController({GameRepository? repo})
//       : _repo = repo ?? GameRepository(); // ✅ initialized only here
  final GameRepository _repo;
final bool testMode;

  GameController({GameRepository? repo, this.testMode = false})
      : _repo = repo ?? GameRepository();
  // GameController({GameRepository? repo})
  //     : _repo = repo ?? GameRepository(); // ✅ default fallback

  final dailyClaim = Rx<DailyClaim?>(null);
  final logs = <GameLog>[].obs;
  // reactive lists for badges and milestones
  final badges = <GameBadge>[].obs;
  final milestones = <Milestone>[].obs;

  final totalPoints = 0.obs;
  final unlockedBadges = <String>[].obs;

  @override
 Future<void>  onInit() async{
    super.onInit();

   await _loadFromRepo();
    // Automatically re-check milestones and badges when totalPoints changes
  ever<int>(totalPoints, (points) {
    print("🎯 Total points changed: $points — checking achievements...");
    checkForAchievements(currentStreak, points);
  });

  }

 // GameController({GameRepository? repo}) : _repo = repo ?? GameRepository();



  // Future<void> _loadFromRepo() async {
  //   dailyClaim.value = await _repo.loadDailyClaim();
  //   logs.assignAll(await _repo.loadLogs());
  //   badges.assignAll(await _repo.loadBadges());
  //   milestones.assignAll(await _repo.loadMilestones());
  // }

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
  
  //  var logs = <GameLog>[].obs;

 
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
    //checkForAchievements(updated.consecutiveDays ?? 0, totalPoints.value);
    dailyClaim.value = updated;
    await _repo.saveDailyClaim(updated);

    // create a log entry
    final log = GameLog(
      id: _generateId(),
      date: now,
      source: 'daily_claim',
      points: DailyClaimService.rewardPerDay,
      assetPath: AppImages.loginBagde
    );
    logs.add(log);
    await _repo.saveLogs(logs);

    // _recalculateTotals();
    // // await _syncUnlocks();
    // checkForAchievements(updated.consecutiveDays ?? 0, totalPoints.value);
    _recalculateTotals();
final currentTotal = totalPoints.value;
await checkForAchievements(updated.consecutiveDays ?? 0, currentTotal);

  }

  bool get hasClaimedToday {
  final claim = dailyClaim.value;
  if (claim?.lastClaimedAt == null) return false;

  final now = DateTime.now();
  final last = claim!.lastClaimedAt!;
  return last.year == now.year && last.month == now.month && last.day == now.day;
}


  // ------------------- Helpers -------------------
  String _generateId() {
    final random = Random();
    return '${DateTime.now().millisecondsSinceEpoch}_${random.nextInt(999999)}';
  }

  // void _recalculateTotals() {
  //   totalPoints.value = logs.fold(0, (sum, l) => sum + (l.points ?? 0));
  // }

  void _recalculateTotals() {
    final int netPoints = logs.fold(0, (sum, l) => sum + (l.points ?? 0));
    
    // FIX: Clamp the calculated net points to a minimum of 0
    //totalPoints.value = netPoints.clamp(0, netPoints.abs() * 2); 
    totalPoints.value = max(0, netPoints);

    // We clamp to 0 and a large positive number (netPoints.abs() * 2 is a quick way 
    // to get a sufficient max value if netPoints is positive)
}

  // ------------------- Week check for UI -------------------
  List<bool> weekChecked() {
    // returns [Sun, Mon, Tue, Wed, Thu, Fri, Sat]
    final now = DateTime.now();
    final todayIndex = now.weekday % 7; // Sun=0 … Sat=6
    final sunday = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: todayIndex));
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


  Future<void> checkForAchievements(int currentStreak, int totalPoints) async {
    final now = DateTime.now();
    bool badgesUpdated = false;
    bool milestonesUpdated = false;

var unlockCounter = 0;
    // 🔹 Badges
    for (var badge in badges) {
       if (badge.unlocked) continue; // 👈 skip already unlocked
      if (!badge.unlocked && currentStreak >= (badge.requiredStreak ?? 0)) {
        badge.unlocked = true;
        badge.unlockedTime ??= now.add(Duration(milliseconds: unlockCounter++));
        badgesUpdated = true;


            final log = GameLog(
        id: _generateId(),
        date: now,
        source: 'badge unlocked: ${badge.id}',
        points: 100,
        assetPath: badge.iconPath
      );
      logs.add(log);

if (!testMode) {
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
    }
    if (badgesUpdated) {
      badges.refresh();
      await _repo.saveBadges(badges.toList());
    }



    // 🔹 Milestones
    print('im entering milestone==================');
    milestones.sort((a, b) => (a.requiredPoints ?? 0).compareTo(b.requiredPoints ?? 0));
print("🎯 Checking achievements: totalPoints=$totalPoints, currentStreak=$currentStreak");
    for (var milestone in milestones) {
       if (milestone.unlocked) continue; // 👈 skip already unlocked
      print("➡️ ${milestone.title} (${milestone.requiredPoints}) unlocked=${milestone.unlocked}");
      if (!milestone.unlocked &&
          totalPoints >= (milestone.requiredPoints ?? 0)) {
        milestone.unlocked = true;
        milestone.unlockedTime ??= now.add(Duration(milliseconds: unlockCounter++));
        milestonesUpdated = true;


        final log = GameLog(
          id: _generateId(),
          date: now,
          source: 'milestone unlock: ${milestone.id}',
          points: 100,
          assetPath: milestone.iconPath,
        );
        logs.add(log);
if (!testMode) {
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
    }
    if (milestonesUpdated) {
      milestones.refresh();
      await _repo.saveMilestones(milestones.toList());
    }

   

    // Save logs + totals if anything changed
    if (badgesUpdated || milestonesUpdated) {
      await _repo.saveLogs(logs);
      _recalculateTotals();
    }
  }



  //   var logged = <GameLog>[].obs;

  // int get totalHabitPoints {
  //   return logged
  //       .where((log) => (log.source?.contains('habit') ?? false))
  //       .map((log) => log.points ?? 0)
  //       .fold(0, (sum, points) => sum + points);
  // }




  // game_controller.dart
}

extension GameControllerStats on GameController {
  /// Points earned today
  int get todayPoints {
    final now = DateTime.now();
    return logs
        .where(
          (g) =>
              g.date != null &&
              g.date!.year == now.year &&
              g.date!.month == now.month &&
              g.date!.day == now.day,
        )
        .fold(0, (sum, g) => sum + (g.points ?? 0));
  }

  /// Points earned yesterday
  int get yesterdayPoints {
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    return logs
        .where(
          (g) =>
              g.date != null &&
              g.date!.year == yesterday.year &&
              g.date!.month == yesterday.month &&
              g.date!.day == yesterday.day,
        )
        .fold(0, (sum, g) => sum + (g.points ?? 0));
  }

  int get pointsMoreThanYesterday {
  final today = todayPoints;
  final yesterday = yesterdayPoints;
  return today - yesterday;
}


  /// Total points for the current week (Sunday–Saturday)
  int get weeklyPoints {
    final now = DateTime.now();
    final sunday = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: now.weekday % 7));
    final saturday = sunday.add(const Duration(days: 6));

    return logs
        .where(
          (g) =>
              g.date != null &&
              !g.date!.isBefore(sunday) &&
              !g.date!.isAfter(saturday),
        )
        .fold(0, (sum, g) => sum + (g.points ?? 0));
  }


  /// Active days this week (days where at least 1 log exists)
  int get weeklyActiveDays {
    final now = DateTime.now();
    final sunday = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: now.weekday % 7));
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
  int get daysLeftForPerfectWeek => 7 - currentStreak;

  /// Best streak so far (from DailyClaim model)
  int get bestStreak => dailyClaim.value?.consecutiveDays ?? 0;

  /// Current streak
  int get currentStreak => dailyClaim.value?.consecutiveDays ?? 0;


/////////=======HABITS========//////////////
  //  int get totalHabitPoints {
  //   return logs
  //       .where((log) => (log.source?.contains('habit') ?? false))
  //       .map((log) => log.points ?? 0)
  //       .fold(0, (sum, points) => sum + points);
  // }
  int get totalHabitPoints {
  final total = logs
      .where((log) => (log.source?.contains('habit') ?? false))
      .map((log) => log.points ?? 0)
      .fold(0, (sum, points) => sum + points);

  return max(0, total); // 👈 clamp to 0
}


 int get weeklyHabitPoints {
    final now = DateTime.now();
    final sunday = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: now.weekday % 7));
    final saturday = sunday.add(const Duration(days: 6));


    return logs
      .where((log) =>
          log.date != null &&
          !log.date!.isBefore(sunday) &&
          !log.date!.isAfter(saturday) &&
          (log.source?.contains('habit') ?? false)) // ✅ habit only
      .fold(0, (sum, log) => sum + (log.points ?? 0));
      }


      
/// ✅ Total habit points earned today
// int get dailyHabitPoints {
//   final now = DateTime.now();
//   final startOfDay = DateTime(now.year, now.month, now.day);

//   return logs
//       .where((log) =>
//           log.date != null &&
//           log.date!.isAfter(startOfDay) &&
//           (log.source?.contains('habit') ?? false)) // ✅ habit only
//       .fold(0, (sum, log) => sum + (log.points ?? 0));
// }
int get dailyHabitPoints {
  final now = DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);

  final total = logs
      .where((log) =>
          log.date != null &&
          log.date!.isAfter(startOfDay) &&
          (log.source?.contains('habit') ?? false))
      .fold(0, (sum, log) => sum + (log.points ?? 0));

  return max(0, total); // 👈 clamp to 0
}

  
}
