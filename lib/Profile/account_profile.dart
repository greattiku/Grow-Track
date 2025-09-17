// lib/screens/account_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final GameController gamificationController = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: Text('Account', style: theme.textTheme.titleLarge),
        actions: [
          IconButton(
            onPressed: () {
              // Handle notifications
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
        centerTitle: true,
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // User profile and highest achievement card
           // Obx(() {
              // final highestAchievement = gamificationController.highestBadge.value ?? gamificationController.highestMilestone.value;
              // final String achievementTitle = highestAchievement?.title ?? 'No Achievement';
              // final String achievementIcon = highestAchievement?.iconPath ?? '';

             // return 
              Container(
                margin: const EdgeInsets.all(16.0),
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Row(
                  children: [
                    // User Profile Picture
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 40, color: Colors.grey),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Good Day, Andrew!',
                            style: theme.textTheme.titleMedium!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              // Achievement Icon
                              // if (achievementIcon.isNotEmpty)
                              //   SvgPicture.asset(achievementIcon, height: 24),
                              // const SizedBox(width: 8),
                              // Expanded(
                              //   child: Text(
                              //     achievementTitle,
                              //     style: theme.textTheme.bodyLarge!.copyWith(
                              //       color: Colors.white,
                              //       fontWeight: FontWeight.w500,
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Arrow icon
                    const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                  ],
                ),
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
  List<Widget> _buildListTiles(BuildContext context, GameController controller) {
    return [
      _CustomListTile(
        title: 'Login reward',
        icon: Icons.card_giftcard,
        onTap: () {
          // Navigate to Login Reward Screen
          Routes.dailyClaim;
        },
      ),
      _CustomListTile(
        title: 'Point History',
        icon: Icons.history,
        onTap: () {
          // Navigate to Point History Screen
          Routes.pointHistory;
        },
      ),
      _CustomListTile(
        title: 'About us',
        icon: Icons.info_outline,
        onTap: () {
          // Navigate to About Us Screen
          Routes.aboutUs;
        },
      ),
      _CustomListTile(
        title: 'Settings',
        icon: Icons.settings_outlined,
        onTap: () {
          // Navigate to Settings Screen
          Routes.settings;
        },
      ),
      _CustomListTile(
        title: 'Support',
        icon: Icons.support_agent,
        onTap: () {
          // Navigate to Support Screen
          Routes.support;
        },
      ),
      _CustomListTile(
        title: 'Privacy Policy',
        icon: Icons.privacy_tip_outlined,
        onTap: () {
          // Navigate to Privacy Policy Screen
          Routes.privacyPolicy;
        },
      ),
      _CustomListTile(
        title: 'Logout',
        icon: Icons.logout,
        onTap: () {
          // Handle user logout
          Routes.logOut;
        },
      ),
    ];
  }
}

class _CustomListTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _CustomListTile({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}