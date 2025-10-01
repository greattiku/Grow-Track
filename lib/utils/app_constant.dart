// lib/utils/app_constants.dart
import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';
import 'package:smart_habit_tracker/utils/images.dart';



class AppConstants {
  static final List<GameBadge> initialBadges = [
    GameBadge(id: 'rookie', title: 'Rookie', description: 'First habit completed', iconPath: AppImages.rookieBadge, requiredStreak: 1),
    GameBadge(id: 'kickstarter', title: 'Kickstarter', description: '3-day streak', iconPath: 'assets/badges/kickstarter.svg', requiredStreak: 3),
    GameBadge(id: 'consistent', title: 'Consistent', description: '7-day streak', iconPath: 'assets/badges/consistent.svg', requiredStreak: 7),
    GameBadge(id: 'committed', title: 'Committed', description: '14-day streak', iconPath: 'assets/badges/committed.svg', requiredStreak: 14),
    GameBadge(id: 'habit_builder', title: 'Habit Builder', description: '21-day streak', iconPath: 'assets/badges/habit_builder.svg', requiredStreak: 21),
    GameBadge(id: 'winner', title: 'Winner', description: '30-day streak', iconPath: 'assets/badges/winner.svg', requiredStreak: 30),
    GameBadge(id: 'relentless', title: 'Relentless', description: '50-day streak', iconPath: 'assets/badges/relentless.svg', requiredStreak: 50),
    GameBadge(id: 'unstoppable', title: 'Unstoppable', description: '75-day streak', iconPath: 'assets/badges/unstoppable.svg', requiredStreak: 75),
    GameBadge(id: 'habit_master', title: 'Habit Master', description: '100-day streak', iconPath: 'assets/badges/habit_master.svg', requiredStreak: 100),
    GameBadge(id: 'iron_will', title: 'Iron Will', description: '150-day streak', iconPath: 'assets/badges/iron_will.svg', requiredStreak: 150),
    GameBadge(id: 'champion', title: 'Champion', description: '200-day streak', iconPath: 'assets/badges/champion.svg', requiredStreak: 200),
    GameBadge(id: 'elite', title: 'Elite', description: '250-day streak', iconPath: 'assets/badges/elite.svg', requiredStreak: 250),
    GameBadge(id: 'powerhouse', title: 'Powerhouse', description: '300-day streak', iconPath: 'assets/badges/powerhouse.svg', requiredStreak: 300),
    GameBadge(id: 'vanguard', title: 'Vanguard', description: '365-day streak', iconPath: 'assets/badges/vanguard.svg', requiredStreak: 365),
  ];

  static final List<Milestone> initialMilestones = [
    Milestone(id: 'pathfinder', title: 'Pathfinder', description: 'First habit created', iconPath: 'assets/milestones/pathfinder.svg', requiredPoints: 1, ),
    Milestone(id: 'adventurer', title: 'Adventurer', description: '120 Points', iconPath: 'assets/milestones/adventurer.svg', requiredPoints: 120, ),
    Milestone(id: 'challenger', title: 'Challenger', description: '250 Points', iconPath: 'assets/milestones/challenger.svg', requiredPoints: 250, ),
    Milestone(id: 'warrior', title: 'Warrior', description: '400 Points', iconPath: 'assets/milestones/warrior.svg', requiredPoints: 400, ),
    Milestone(id: 'guardian', title: 'Guardian', description: '600 Points', iconPath: 'assets/milestones/guardian.svg', requiredPoints: 600, ),
    Milestone(id: 'conqueror', title: 'Conqueror', description: '850 Points', iconPath: 'assets/milestones/conqueror.svg', requiredPoints: 850, ),
    Milestone(id: 'trailblazer', title: 'Trailblazer', description: '1150 Points', iconPath: 'assets/milestones/trailblazer.svg', requiredPoints: 1150, ),
    Milestone(id: 'achiever', title: 'Achiever', description: '1500 Points', iconPath: 'assets/milestones/achiever.svg', requiredPoints: 1500, ),
    Milestone(id: 'champion_m', title: 'Champion', description: '1900 Points', iconPath: 'assets/milestones/champion.svg', requiredPoints: 1900,),
    Milestone(id: 'hero', title: 'Hero', description: '2350 Points', iconPath: 'assets/milestones/hero.svg', requiredPoints: 2350,),
    Milestone(id: 'victor', title: 'Victor', description: '2850 Points', iconPath: 'assets/milestones/victor.svg', requiredPoints: 2850, ),
    Milestone(id: 'titan', title: 'Titan', description: '3400 Points', iconPath: 'assets/milestones/titan.svg', requiredPoints: 3400, ),
    Milestone(id: 'gladiator', title: 'Gladiator', description: '4000 Points', iconPath: 'assets/milestones/gladiator.svg', requiredPoints: 4000,),
    Milestone(id: 'master', title: 'Master', description: '4650 Points', iconPath: 'assets/milestones/master.svg', requiredPoints: 4650, ),
  ];
}