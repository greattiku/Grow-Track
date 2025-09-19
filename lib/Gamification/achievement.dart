import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/current_achievement_card.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';
import 'package:smart_habit_tracker/utils/app_constant.dart';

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
    Color _applyOpacity(Color color, double opacity) {
  assert(opacity >= 0 && opacity <= 1);
  // convert to 0-255 alpha to avoid precision loss
  return color.withAlpha((opacity * 255).round());
}
    final theme = Theme.of(context);
    return Column(
      // mainAxisSize:MainAxisSize.min, // Use min size to prevent unnecessary space
      children: [
        Container(
          width: 120,
          height: 134,
          // padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: 
              unlocked ? theme.colorScheme.primary : theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              SizedBox(height: 15),
              unlocked?
              SvgPicture.asset(
                iconPath ?? 'assets/placeholder.svg',
                height: 67,
              ): Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(360),
                  color:  Color.fromARGB(255, 66, 65, 65)// _applyOpacity(const Color.fromARGB(255, 50, 52, 55),0.0),
                ),
                child: Icon(Icons.lock,color:  Color.fromARGB(255, 245, 240, 240),),),
              SizedBox(height: 8),
              Text(
                title ?? "",
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.whiteTextColor,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
                overflow:
                    TextOverflow.ellipsis, // Prevents overflow on long titles
              ),

              Text(
                description != null ? '$description' : '',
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

// class AchievementsScreen extends StatefulWidget {
//   const AchievementsScreen({super.key});

//   @override
//   State<AchievementsScreen> createState() => _AchievementsScreenState();
// }

// class _AchievementsScreenState extends State<AchievementsScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//   _tabController.addListener(() {
//     setState(() {}); // rebuild on tab switch
//   });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   GameBadge? getLatestBadge() {
//   final unlocked = AppConstants.initialBadges
//       .where((b) => b.unlocked)
//       .toList();
//   if (unlocked.isEmpty) return null;
//   unlocked.sort((a, b) => b.unlockedTime!.compareTo(a.unlockedTime!));
//   return unlocked.first;
// }

// Milestone? getLatestMilestone() {
//   final unlocked = AppConstants.initialMilestones
//       .where((m) => m.unlocked)
//       .toList();
//   if (unlocked.isEmpty) return null;
//   unlocked.sort((a, b) => b.unlockedTime!.compareTo(a.unlockedTime!));
//   return unlocked.first;
// }


//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(
//             Icons.arrow_back,
//             color: Theme.of(context).colorScheme.onSecondary,
//           ),
//         ),
//         centerTitle: true,
//         title: Text('Achievements', style: theme.textTheme.titleLarge),
//         backgroundColor: theme.scaffoldBackgroundColor,
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0),
//         child: Column(
//           children: [
//             // Your main achievement card widget
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Container(
//                 width: double.infinity,
//                 height: 200,
//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.primary,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child:  Builder(
//   builder: (_) {
//     if (_tabController.index == 0) {
//       final badge = getLatestBadge();
//       if (badge == null) {
//         return Center(child: Text("No badges unlocked yet"));
//       }
//       return AchievementCard(
//         title: badge.title,
//         description: badge.description,
//         iconPath: badge.iconPath,
//         unlocked: badge.unlocked,
//         requirement: badge.requiredStreak,
//       );
//     } else {
//       final milestone = getLatestMilestone();
//       if (milestone == null) {
//         return Center(child: Text("No milestones unlocked yet"));
//       }
//       return AchievementCard(
//         title: milestone.title,
//         description: milestone.description,
//         iconPath: milestone.iconPath,
//         unlocked: milestone.unlocked,
//         requirement: milestone.requiredPoints,
//       );
//     }
//   },
// ),

//               ),
//             ),
//             Expanded(
//               // This Expanded widget is crucial
//               child: Column(
//                 children: [
//                   TabBar(
//                     controller: _tabController,
//                     indicatorColor: theme.colorScheme.primary,
//                     labelColor: theme.colorScheme.primary,
//                     unselectedLabelColor: theme.colorScheme.onSurface,
//                     dividerColor: Colors.transparent,
//                     //                  indicatorSize: TabBarIndicatorSize.label, // Makes indicator width match the label
//                     // indicatorPadding: const EdgeInsets.symmetric(horizontal: 20),
//                     tabs: [
//                       Tab(
//                         child: CustomTabLabel(
//                           text: 'Badges',
//                           isSelected: _tabController.index == 0,
//                           alignment: Alignment.bottomLeft,
//                         ),
//                       ),
//                       Tab(
//                         child: CustomTabLabel(
//                           text: 'Milestones',
//                           isSelected: _tabController.index == 1,
//                           alignment: Alignment.centerRight,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Expanded(
//                     child: TabBarView(
//                       controller: _tabController,
//                       children: [
//                         // Grid of Badges
//                         GridView.builder(
//                           padding: EdgeInsets.only(top: 16),
//                           gridDelegate:
//                               const SliverGridDelegateWithFixedCrossAxisCount(
//                                 crossAxisCount: 3,
//                                 // mainAxisSpacing: 12,
//                                 //  crossAxisSpacing: 12,
//                                 // childAspectRatio: 0.8,
//                               ),
//                           itemCount: AppConstants.initialBadges.length,
//                           itemBuilder: (_, i) {
//                             final GameBadge badge =
//                                 AppConstants.initialBadges[i];
//                             return AchievementCard(
//                               title: badge.title,
//                               description: badge.description,
//                               iconPath: badge.iconPath,
//                               unlocked: badge.unlocked,
//                               requirement: badge.requiredStreak,
//                             );
//                           },
//                         ),
//                         // Grid of Milestones
//                         GridView.builder(
//                           padding: EdgeInsets.only(top: 16),
//                           gridDelegate:
//                               const SliverGridDelegateWithFixedCrossAxisCount(
//                                 crossAxisCount: 3,
//                                 // mainAxisSpacing: 12,
//                                 // crossAxisSpacing: 12,
//                                 // childAspectRatio: 0.8,
//                               ),
//                           itemCount: AppConstants.initialMilestones.length,
//                           itemBuilder: (_, i) {
//                             final Milestone milestone =
//                                 AppConstants.initialMilestones[i];
//                             return AchievementCard(
//                               title: milestone.title,
//                               description: milestone.description,
//                               iconPath: milestone.iconPath,
//                               unlocked: milestone.unlocked,
//                               requirement: milestone.requiredPoints,
//                             );
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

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
      child: Text(
        text,
        style: theme.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: theme.colorScheme.onSecondary,
          fontSize: 16,
        ),
      ),
    );
  }
}


// lib/screens/achievement_screen.dart


// class AchievementsScreen extends StatefulWidget {
//   const AchievementsScreen({super.key});

//   @override
//   State<AchievementsScreen> createState() => _AchievementsScreenState();
// }

// class _AchievementsScreenState extends State<AchievementsScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   final gameController = Get.find<GameController>();

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//     // _tabController.addListener(() {
//     //   setState(() {}); // rebuild on tab switch
//     // });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   // UPDATED: Use the gameController to get the latest badge
//   GameBadge? getLatestBadge() {
//     final unlocked = gameController.badges.where((b) => b.unlocked).toList();
//     if (unlocked.isEmpty) return null;
//     unlocked.sort((a, b) => b.unlockedTime!.compareTo(a.unlockedTime!));
//     return unlocked.first;
//   }

//   // UPDATED: Use the gameController to get the latest milestone
//   Milestone? getLatestMilestone() {
//     final unlocked = gameController.milestones.where((m) => m.unlocked).toList();
//     if (unlocked.isEmpty) return null;
//     unlocked.sort((a, b) => b.unlockedTime!.compareTo(a.unlockedTime!));
//     return unlocked.first;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(
//             Icons.arrow_back,
//             color: Theme.of(context).colorScheme.onSecondary,
//           ),
//         ),
//         centerTitle: true,
//         title: Text('Achievements', style: theme.textTheme.titleLarge),
//         backgroundColor: theme.scaffoldBackgroundColor,
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0),
//         child: Column(
//           children: [
//             // Your main achievement card widget
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Container(
//                 width: double.infinity,
//                 height: 200,
//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.primary,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Builder(
//                   builder: (_) {
//                     if (_tabController.index == 0) {
//                       final badge = getLatestBadge();
//                       if (badge == null) {
//                         return Center(child: Text("No badges unlocked yet", style: TextStyle(color: Colors.white70)));
//                       }
//                       return CurrentAchievementCard(
//                         title: badge.title,
//                         description: badge.description,
//                         iconPath: badge.iconPath,
//                         rewardPoints: 100,
//                       );
//                     } else {
//                       final milestone = getLatestMilestone();
//                       if (milestone == null) {
//                         return Center(child: Text("No milestones unlocked yet", style: TextStyle(color: Colors.white70)));
//                       }
//                       return CurrentAchievementCard(
//                         title: milestone.title,
//                         description: milestone.description,
//                         iconPath: milestone.iconPath,
//                         rewardPoints: 100,
//                       );
//                     }
//                   },
//                 ),
//               ),
//             ),
//             Expanded(
//               child: Column(
//                 children: [
//                   TabBar(
//                     controller: _tabController,
//                     indicatorColor: theme.colorScheme.primary,
//                     labelColor: theme.colorScheme.primary,
//                     unselectedLabelColor: theme.colorScheme.onSurface,
//                     dividerColor: Colors.transparent,
//                     tabs: [
//                       Tab(
//                         child: CustomTabLabel(
//                           text: 'Badges',
//                           isSelected: _tabController.index == 0,
//                           alignment: Alignment.bottomLeft,
//                         ),
//                       ),
//                       Tab(
//                         child: CustomTabLabel(
//                           text: 'Milestones',
//                           isSelected: _tabController.index == 1,
//                           alignment: Alignment.centerRight,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Expanded(
//                     child: TabBarView(
//                       controller: _tabController,
//                       children: [
//                         // Grid of Badges
//                         GridView.builder(
//                           padding: EdgeInsets.only(top: 16),
//                           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 3,
//                           ),
//                           itemCount: gameController.badges.length, // UPDATED: Use gameController list
//                           itemBuilder: (_, i) {
//                             final GameBadge badge = gameController.badges[i]; // UPDATED: Use gameController list
//                             return AchievementCard(
//                               title: badge.title,
//                               description: badge.description,
//                               iconPath: badge.iconPath,
//                               unlocked: badge.unlocked,
//                               requirement: badge.requiredStreak,
//                             );
//                           },
//                         ),
//                         // Grid of Milestones
//                         GridView.builder(
//                           padding: EdgeInsets.only(top: 16),
//                           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 3,
//                           ),
//                           itemCount: gameController.milestones.length, // UPDATED: Use gameController list
//                           itemBuilder: (_, i) {
//                             final Milestone milestone = gameController.milestones[i]; // UPDATED: Use gameController list
//                             return AchievementCard(
//                               title: milestone.title,
//                               description: milestone.description,
//                               iconPath: milestone.iconPath,
//                               unlocked: milestone.unlocked,
//                               requirement: milestone.requiredPoints,
//                             );
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// achievements_screen.dart


class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final gameController = Get.find<GameController>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // This is still needed for the TabBar indicator
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Use the gameController to get the latest badge
  GameBadge? getLatestBadge() {
    final unlocked = gameController.badges.where((b) => b.unlocked).toList();
    if (unlocked.isEmpty) return null;
    unlocked.sort((a, b) => b.unlockedTime!.compareTo(a.unlockedTime!));
    return unlocked.first;
  }

  // Use the gameController to get the latest milestone
  Milestone? getLatestMilestone() {
    final unlocked = gameController.milestones.where((m) => m.unlocked).toList();
    if (unlocked.isEmpty) return null;
    unlocked.sort((a, b) => b.unlockedTime!.compareTo(a.unlockedTime!));
    return unlocked.first;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        //... your AppBar code
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Obx(() { // Use Obx here
                  if (_tabController.index == 0) {
                    final badge = getLatestBadge();
                    if (badge == null) {
                      return const Center(child: Text("No badges unlocked yet", style: TextStyle(color: Colors.white70)));
                    }
                    return CurrentAchievementCard(
                      title: badge.title,
                      description: badge.description,
                      iconPath: badge.iconPath,
                      rewardPoints: 100,
                    );
                  } else {
                    final milestone = getLatestMilestone();
                    if (milestone == null) {
                      return const Center(child: Text("No milestones unlocked yet", style: TextStyle(color: Colors.white70)));
                    }
                    return CurrentAchievementCard(
                      title: milestone.title,
                      description: milestone.description,
                      iconPath: milestone.iconPath,
                      rewardPoints: 100,
                    );
                  }
                }),
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  TabBar(
                    controller: _tabController,
                    indicatorColor: theme.colorScheme.primary,
                    labelColor: theme.colorScheme.primary,
                    unselectedLabelColor: theme.colorScheme.onSurface,
                    dividerColor: Colors.transparent,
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
                        Obx(
                          () => GridView.builder(
                            padding: const EdgeInsets.only(top: 16),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                            ),
                            itemCount: gameController.badges.length,
                            itemBuilder: (_, i) {
                              final GameBadge badge = gameController.badges[i];
                              return AchievementCard(
                                title: badge.title,
                                description: badge.description,
                                iconPath: badge.iconPath,
                                unlocked: badge.unlocked,
                                requirement: badge.requiredStreak,
                              );
                            },
                          ),
                        ),
                        // Grid of Milestones
                        Obx(
                          () => GridView.builder(
                            padding: const EdgeInsets.only(top: 16),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                            ),
                            itemCount: gameController.milestones.length,
                            itemBuilder: (_, i) {
                              final Milestone milestone = gameController.milestones[i];
                              return AchievementCard(
                                title: milestone.title,
                                description: milestone.description,
                                iconPath: milestone.iconPath,
                                unlocked: milestone.unlocked,
                                requirement: milestone.requiredPoints,
                              );
                            },
                          ),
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