import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';
import 'package:smart_habit_tracker/utils/app_constant.dart';

// // Your provided AchievementCard widget
// class AchievementCard extends StatelessWidget {
//   final String? iconPath;
//   final String? title;
//   final String? description;
//   final bool unlocked;
//   final int? requirement;

//   const AchievementCard({
//     super.key,
//     this.iconPath,
//     this.title,
//     this.description,
//     this.unlocked = false,
//     this.requirement,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           height: 134,
//           width: 120,
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Theme.of(context).colorScheme.primary,
//             // unlocked
//             //     ? theme.colorScheme.primary.withOpacity(0.1)
//             //     : theme.colorScheme.surface,
//             borderRadius: BorderRadius.circular(12),
//             // border: Border.all(
//             //   // color: unlocked
//             //   //     ? theme.colorScheme.primary
//             //   //     : theme.colorScheme.onSurface.withOpacity(0.2),
//             // ),
//           ),
//           child: Column(
//             children: [
//               // SvgPicture.asset(
//               //   iconPath ?? 'assets/placeholder.svg',
//               //   height: 60,
//               // ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           title ?? "",
//           style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//             fontWeight: FontWeight.bold,
//             color: unlocked
//                 ? Theme.of(context).colorScheme.surface
//                 : Theme.of(context).colorScheme.primary,
//           ),
//           textAlign: TextAlign.center,
//           overflow: TextOverflow.ellipsis,
//         ),
//         Text(
//           requirement != null ? '$requirement points' : '',
//           style: Theme.of(context).textTheme.bodySmall,
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter_svg/flutter_svg.dart';
import 'package:smart_habit_tracker/utils/colors.dart';

class AchievementCard extends StatelessWidget {
  final String? iconPath;
  final String? title;
  final String? description;
  final bool unlocked;
  final int? requirement;

  const AchievementCard({
    super.key,
    this.iconPath,
    this.title,
    this.description,
    this.unlocked = false,
    this.requirement,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      // mainAxisSize:MainAxisSize.min, // Use min size to prevent unnecessary space
      children: [
        Container(
          width: 120,
          height: 134,
          // padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            //  unlocked ? theme.colorScheme.primary.withOpacity(0.1) : theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            // border: Border.all(
            //   color: unlocked ? theme.colorScheme.primary : theme.colorScheme.onSurface.withOpacity(0.2),
            // ),
          ),
          child: Column(
            children: [
              SizedBox(height: 15),
              Image.asset(iconPath ?? 'assets/placeholder.svg', height: 67),
              SizedBox(height: 8),
              Text(
                title ?? "",
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.whiteTextColor,
                  fontSize: 12,
                  // unlocked
                  //     ? theme.colorScheme.onSurface
                  //     : theme.colorScheme.onSurface.withOpacity(0.5),
                ),
                textAlign: TextAlign.center,
                overflow:
                    TextOverflow.ellipsis, // Prevents overflow on long titles
              ),

              Text(
                description !=null ? '$description' : '',
              //  requirement != null ? '$requirement-day Streak' : '',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.whiteTextColor,
                  fontSize: 8,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Text('Achievements', style: theme.textTheme.titleLarge),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            // Your main achievement card widget
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            Expanded(
              // This Expanded widget is crucial
              child: Column(
                children: [
                  TabBar(
                    controller: _tabController,
                    indicatorColor: theme.colorScheme.primary,
                    labelColor: theme.colorScheme.primary,
                    unselectedLabelColor: theme.colorScheme.onSurface,
                    dividerColor: Colors.transparent,
                    //                  indicatorSize: TabBarIndicatorSize.label, // Makes indicator width match the label
                    // indicatorPadding: const EdgeInsets.symmetric(horizontal: 20),
                    tabs: [
                      Tab(
                        child: CustomTabLabel(
                          text: 'Badges',
                          isSelected: _tabController.index == 0,
                          alignment: Alignment.bottomLeft,
                        ),
                      ),
                      Tab(
                        child: CustomTabLabel(
                          text: 'Milestones',
                          isSelected: _tabController.index == 1,
                          alignment: Alignment.centerRight,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        // Grid of Badges
                        GridView.builder(
                          padding: EdgeInsets.only(top: 16),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                // mainAxisSpacing: 12,
                                //  crossAxisSpacing: 12,
                                // childAspectRatio: 0.8,
                              ),
                          itemCount: AppConstants.initialBadges.length,
                          itemBuilder: (_, i) {
                            final GameBadge badge =
                                AppConstants.initialBadges[i];
                            return AchievementCard(
                              title: badge.title,
                              description: badge.description,
                              iconPath: badge.iconPath,
                              unlocked: badge.unlockedAt,
                              requirement: badge.requiredStreak,
                            );
                          },
                        ),
                        // Grid of Milestones
                        GridView.builder(
                          padding: EdgeInsets.only(top: 16),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                // mainAxisSpacing: 12,
                                // crossAxisSpacing: 12,
                                // childAspectRatio: 0.8,
                              ),
                          itemCount: AppConstants.initialMilestones.length,
                          itemBuilder: (_, i) {
                            final Milestone milestone =
                                AppConstants.initialMilestones[i];
                            return AchievementCard(
                              title: milestone.title,
                              description: milestone.description,
                              iconPath: milestone.iconPath,
                              unlocked: milestone.unlockedAt,
                              requirement: milestone.requiredPoints,
                            );
                          },
                        ),
                      ],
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

class CustomTabLabel extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Alignment alignment;

  const CustomTabLabel({
    super.key,
    required this.text,
    required this.isSelected,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: alignment,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Text(
          text,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSecondary,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
