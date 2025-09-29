import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/achievement.dart';
import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/current_achievement_card.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';
import 'package:smart_habit_tracker/utils/images.dart';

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
    final unlocked = gameController.milestones
        .where((m) => m.unlocked)
        .toList();
    if (unlocked.isEmpty) return null;
    unlocked.sort((a, b) => b.unlockedTime!.compareTo(a.unlockedTime!));
    return unlocked.first;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Achievements',
          style: theme.textTheme.headlineMedium?.copyWith(
            color: theme.colorScheme.onSecondary,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
          color: theme.colorScheme.onSecondary,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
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
                child: Obx(() {
                  // Use Obx here
                  if (_tabController.index == 0) {
                    final badge = getLatestBadge();
                    if (badge == null) {
                      return const Center(
                        child: Text(
                          "No badges unlocked yet",
                          style: TextStyle(color: Colors.white70),
                        ),
                      );
                    }
                    return CurrentAchievementCard(
                      title: badge.title,
                      description: badge.message,
                      iconPath: AppImages.goldCoin,
                      icon2: badge.iconPath,
                      rewardPoints: 100,
                    );
                  } else {
                    final milestone = getLatestMilestone();
                    if (milestone == null) {
                      return const Center(
                        child: Text(
                          "No milestones unlocked yet",
                          style: TextStyle(color: Colors.white70),
                        ),
                      );
                    }
                    return CurrentAchievementCard(
                      title: milestone.title,
                      description: milestone.message,
                      iconPath: AppImages.goldCoin,
                      icon2: milestone.iconPath,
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
                            shrinkWrap:
                                true, // Takes up only the space its children need
                            padding: const EdgeInsets.only(top: 16),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  //mainAxisSpacing: 1,      // reduced from 40 to something smaller
                                  crossAxisSpacing: 8,
                                  childAspectRatio: 0.7,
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
                            shrinkWrap:
                                true, // Takes up only the space its children need
                            padding: const EdgeInsets.only(top: 16),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 8,
                                  childAspectRatio: 0.7,
                                ),
                            itemCount: gameController.milestones.length,
                            itemBuilder: (_, i) {
                              final Milestone milestone =
                                  gameController.milestones[i];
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
