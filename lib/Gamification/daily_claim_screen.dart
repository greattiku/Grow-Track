import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:smart_habit_tracker/Gamification/current_achievement_card.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/utils/colors.dart';
import 'package:smart_habit_tracker/utils/helper_utility.dart';
import 'package:smart_habit_tracker/utils/images.dart';

class DailyClaimScreen extends StatelessWidget {
  DailyClaimScreen({super.key});

  final GameController ctrl = Get.put(GameController());

  final List<String> days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
          color: Theme.of(context).colorScheme.onSecondary,
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: Obx(() {
              final claim = ctrl.dailyClaim.value;
              final currentDay = claim?.currentDay ?? 0;
              final streak = claim?.consecutiveDays ?? 0;
              final lastClaim = claim?.lastClaimedAt;

              final alreadyClaimedToday =
                  lastClaim != null &&
                  DateTime(lastClaim.year, lastClaim.month, lastClaim.day) ==
                      DateTime(today.year, today.month, today.day);

              final checked = ctrl.weekChecked();

              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SvgPicture.asset(AppImages.fire, height: 150),
                  Text(
                    '$streak',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Day Streak',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Row: week boxes Sun - Sat
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(7, (i) {
                        final isChecked = checked[i];
                        return _buildDayBox(context, days[i], isChecked);
                      }),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Text(
                    alreadyClaimedToday
                        ? 'Wow! You have made it $streak perfect streaks in a row'
                        : 'Claim your daily reward!',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 200),

                  // Claim button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: alreadyClaimedToday
                        ? null
                        : () async {
                            try {
                              await ctrl.claimDaily();

                              showAchievementOverlay();
                            } catch (e) {
                              Get.snackbar(
                                'Claim Failed',
                                e.toString(),
                                snackPosition: SnackPosition.BOTTOM,
                              );
                            }
                          },
                    child: Text(
                      alreadyClaimedToday
                          ? 'Already claimed'
                          : 'Claim Login Reward',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Text(
                    'Miss a day and your streak resets. Badges remain unlocked.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),
                  Text(
                    'Last claimed: ${lastClaim != null ? formatDateWithSuffix(lastClaim.toLocal()) : "Not yet"}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildDayBox(BuildContext context, String label, bool isClaimed) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
        ),
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: isClaimed
                ? Theme.of(context).colorScheme.primary
                : AppColors.whiteTextColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isClaimed
                  ? Colors.transparent
                  : Theme.of(context).colorScheme.secondary,
            ),
          ),
        ),
        const SizedBox(height: 6),
      ],
    );
  }
}

class AchievementOverlay extends StatefulWidget {
  final String title;
  final String message;
  final String animatedSvg; // The one that scales/animates
  final String? secondarySvg; // Appears after animation
  final int? points;

  const AchievementOverlay({
    super.key,
    required this.title,
    required this.message,
    required this.animatedSvg,
    this.secondarySvg,
    this.points,
  });

  @override
  State<AchievementOverlay> createState() => _AchievementOverlayState();
}

class _AchievementOverlayState extends State<AchievementOverlay>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  late AnimationController _delayedController;
  late Animation<double> _fadeTextAnim;

  @override
  void initState() {
    super.initState();

    // Main badge animation
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    );

    _scaleAnim = CurvedAnimation(
      parent: _mainController,
      curve: Curves.elasticOut,
    );

    _fadeAnim = CurvedAnimation(parent: _mainController, curve: Curves.easeIn);

    // Delayed text/secondary icon fade in
    _delayedController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeTextAnim = CurvedAnimation(
      parent: _delayedController,
      curve: Curves.easeIn,
    );


  // 🔥 Delay until widget is fully built, then start animations fresh
  Future.microtask(() {
    _mainController.reset();
    _delayedController.reset();

    _mainController.forward().whenComplete(() {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) _delayedController.forward();
      });
    });
  });
    // Start badge first, then text after
    // _mainController.forward().whenComplete(() {
    //   Future.delayed(const Duration(milliseconds: 100), () {
    //     _delayedController.forward();
    //   });
    // });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _delayedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.7),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // First: Badge animates in
            ScaleTransition(
              scale: _scaleAnim,
              child: FadeTransition(
                opacity: _fadeAnim,
                child: SizedBox(
  height: 300,
  width: 300,
  child: SvgPicture.asset(
    widget.animatedSvg,
    fit: BoxFit.contain, // or BoxFit.cover if you want it to crop/expand
  ),
),

              ),
            ),
            const SizedBox(height: 16),

            Text(
              widget.title,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Theme.of(context).colorScheme.surface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            // Second: Title + Message + Points fade in after badge
            FadeTransition(
              opacity: _fadeTextAnim,
              child: Column(
                children: [
                  if (widget.secondarySvg != null) ...[
                    Image.asset(widget.secondarySvg!, height: 60),
                    // const SizedBox(height: 12),
                  ],
                  if (widget.points != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      '+${widget.points}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // const SizedBox(height: 8),
                    Text(
                      'Coins Earned',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                    ),
                    onPressed: () => Get.back(),
                    child: Text(
                      "OK",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Example usage:
void showAchievementOverlay() async {
  await Get.dialog(
    const AchievementOverlay(
      title: 'Your Login Reward',
      message: 'You earned coins for staying consistent!',
      animatedSvg: AppImages.loginBagde, // main badge animates
      secondarySvg: AppImages.pngGoldCoin, // appears later
      points: 100,
    ),
    barrierDismissible: false,
  );
}

// Example usage
// void showAchievementOverlay() {
//   Get.dialog(
//     AchievementOverlay(
//       title: 'New Badge Unlocked!',
//       message: 'You completed 7 days in a row 🎉',
//       svgAsset: 'assets/badges/streak_7.svg',
//       points: 100,
//       lottieAsset: 'assets/animations/confetti.json',
//     ),
//     barrierDismissible: false,
//   );
// }

// // Example usage to trigger the overlay from anywhere:
// void showAchievementOverlay() {
//   Get.dialog(
//     const AchievementOverlay(
//       title: 'New Badge Unlocked!',
//       message: 'You have completed 10 habits and unlocked the Habit Master badge.',
//       imageUrl: 'assets/badges/habit_master.svg',
//       points: 100,
//       lottieAsset: 'assets/animations/confetti.json',
//     ),
//     barrierDismissible: false, // user must tap OK
//     barrierColor: Colors.transparent, // <- keep backdrop from overriding our own
//   );
// }

//To show the 'Habit Created' screen
// void showHabitCreatedOverlay() {
//   Get.dialog(
//     AchievementOverlay(
//       title: 'Habit Created!',
//       message: 'You\'re all set. Let\'s start building your streak.',
//       points: 500,
//       lottieAsset: 'assets/animations/confetti.json',
//     ),
//   );
// }
