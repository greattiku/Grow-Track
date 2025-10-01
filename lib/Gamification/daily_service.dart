import 'package:smart_habit_tracker/Gamification/daily_claim.dart';

class DailyClaimService {
  static const int rewardPerDay = 100;

  /// Input: previous DailyClaim (or null)
  /// Output: new DailyClaim
  /// Throws Exception("Already claimed today!") if already claimed
  DailyClaim claim(DailyClaim? previous) {
    final now = DateTime.now();
    final todayMidnight = DateTime(now.year, now.month, now.day);

    if (previous == null || previous.lastClaimedAt == null) {
      return DailyClaim(
        currentDay: 1,
        lastClaimedAt: now,
        totalPoints: rewardPerDay,
      );
    }

    final last = previous.lastClaimedAt!;
    final lastMidnight = DateTime(last.year, last.month, last.day);

    // Already claimed today
    if (lastMidnight == todayMidnight) {
      throw Exception("Already claimed today!");
    }

    final diffDays = todayMidnight.difference(lastMidnight).inDays;

    // consecutive day
    if (diffDays == 1) {
      return DailyClaim(
        currentDay: (previous.currentDay ?? 0) + 1,
        lastClaimedAt: now,
        totalPoints: (previous.totalPoints ?? 0) + rewardPerDay,
      );
    }

    // missed day(s) -> reset to day 1 (but still give reward for claiming now)
    return DailyClaim(
      currentDay: 1,
      lastClaimedAt: now,
      totalPoints: (previous.totalPoints ?? 0) + rewardPerDay,
    );
  }
}
