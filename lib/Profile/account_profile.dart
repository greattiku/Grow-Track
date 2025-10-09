// lib/screens/account_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/current_achievement_card.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/point_history.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/images.dart';

extension GameControllerX on GameController {
  GameBadge? getLatestBadge() {
    final unlocked = badges.where((b) => b.unlocked).toList();
    if (unlocked.isEmpty) return null;
    unlocked.sort((a, b) => b.unlockedTime!.compareTo(a.unlockedTime!));
    return unlocked.first;
  }
}

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final GameController gamificationController = Get.find();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            GestureDetector(
              onTap: () => Get.toNamed(Routes.achievement),
              child: Column(
                children: [
                  // 🔹 Top Blue Section (Current Achievement)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child:
                        Obx(() {
                          final unlocked = gamificationController.badges
                              .where((b) => b.unlocked)
                              .toList();
                          if (unlocked.isEmpty) {
                            return const CompactAchievementCard(
                              title: "No achievements yet",
                              description:
                                  "Start your journey to unlock badges",
                            );
                          }

                          unlocked.sort(
                            (a, b) =>
                                b.unlockedTime!.compareTo(a.unlockedTime!),
                          );
                          final latest = unlocked.first;

                          return CompactAchievementCard(
                            iconPath: latest.iconPath,
                            title: latest.title,
                            description: latest.message,
                          );
                        }),
                  ),

                  // Arrow icon
                ],
              ),
              // ),
            ),
            // }),

            // Menu Options as ListTiles
            ..._buildListTiles(context, gamificationController),
          ],
        ),
      ),
    );
  }

  // Helper method to build a list of menu options
  List<Widget> _buildListTiles(
    BuildContext context,
    GameController controller,
  ) {
    return [
      _CustomListTile(
        title: 'Login reward',
        iconPath: AppImages.login,
        onTap: () {
          // Navigate to Login Reward Screen
          Get.toNamed(Routes.dailyClaim);
        },
      ),
      _CustomListTile(
        title: 'Point History',
        iconPath: AppImages.pngGoldCoin,
        onTap: () {
          // Navigate to Point History Screen
          Get.toNamed(Routes.pointHistory);
        },
      ),
      _CustomListTile(
        title: 'About us',
        iconPath: AppImages.info,
        onTap: () {
          // Navigate to About Us Screen
          Get.toNamed(Routes.aboutUs);
        },
      ),
      _CustomListTile(
        title: 'Settings',
        iconPath: AppImages.settings,
        onTap: () {
          // Navigate to Settings Screen
          Get.toNamed(Routes.settings);
        },
      ),
      _CustomListTile(
        title: 'Support',
        iconPath: AppImages.support,
        onTap: () {
          // Navigate to Support Screen
          Get.toNamed(Routes.support);
        },
      ),
      _CustomListTile(
        title: 'Privacy Policy',
        iconPath: AppImages.privacyPolicy,
        onTap: () {
          // Navigate to Privacy Policy Screen
          Get.toNamed(Routes.privacyPolicy);
        },
      ),
      _CustomListTile(
        title: 'Logout',
        iconPath: AppImages.logout,
        onTap: () {
          // Handle user logout
          confirmLogout(context);
          // Get.toNamed(Routes.logOut);
        },
      ),
    ];
  }

  void confirmLogout(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: Center(
          child: Text(
            "Confirm Logout",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).primaryColor,
              fontSize: 20,
            ),
          ),
        ),
        content: Text(
          "Are you sure you want to logout?",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSecondary,
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () => Get.back(), // close dialog
                child: Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  Get.back(); // close dialog first
                  Get.find<AuthController>().logout(); // then logout
                },
                child: Text("Logout"),
              ),
            ],
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }
}

class _CustomListTile extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback onTap;

  const _CustomListTile({
    required this.title,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Check if the file is an SVG
    final isSvg = iconPath.toLowerCase().endsWith('.svg');

    return ListTile(
      leading: isSvg
          ? SvgPicture.asset(
              iconPath,
              height: 24,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.onSecondary, // or any color
                BlendMode.srcIn,
              ),
            )
          : Image.asset(iconPath, height: 24),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Theme.of(context).colorScheme.onSecondary,
      ),
      onTap: onTap,
    );
  }
}

class CompactAchievementCard extends StatelessWidget {
  final String? iconPath;
  final String? title;
  final String? description;

  const CompactAchievementCard({
    super.key,
    this.iconPath,
    this.title,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Badge icon on the left
          iconPath == null
              ? const Icon(Icons.card_giftcard, size: 40, color: Colors.white)
              : SvgPicture.asset(iconPath!, height: 40, width: 40),

          const SizedBox(width: 12),

          // Title + description
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title ?? "No Achievement Yet",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description ?? "Keep going to unlock achievements",
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Arrow icon at far right (like in screenshot)
          const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
        ],
      ),
    );
  }
}
