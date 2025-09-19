// lib/screens/account_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/point_history.dart';
import 'package:smart_habit_tracker/routes/pages_route.dart';
import 'package:smart_habit_tracker/utils/images.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final GameController gamificationController = Get.find();

    return Scaffold(
      appBar: AppBar(
        // leading: IconButton(onPressed: (){
        //   Get.toNamed(Routes.profile);
        // }, icon: Icons),
        title: Text('Account', style: theme.textTheme.titleLarge),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(Routes.notification);
            },
            icon:  Icon(Icons.notifications,color: Theme.of(context).primaryColorDark,),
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
              GestureDetector(
                onTap: () => Get.toNamed(Routes.achievement),
                child: Container(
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
          Get.toNamed(Routes.logOut);
        },
      ),
    ];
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
            )
          : Image.asset(
              iconPath,
              height: 24,
            ),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
