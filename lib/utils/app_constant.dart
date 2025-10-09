// lib/utils/app_constants.dart
import 'package:smart_habit_tracker/Gamification/badges.dart';
import 'package:smart_habit_tracker/Gamification/milestone.dart';
import 'package:smart_habit_tracker/utils/images.dart';

class AppConstants {
  static final List<GameBadge> initialBadges = [
    GameBadge(
      id: 'rookie',
      title: 'Rookie',
      description: '1-day streak',
      iconPath: AppImages.pngRookie,
      requiredStreak: 1,
      message: 'You just earned your first badge. Unlock \nmore badges to collect the Trail blazer badge'
    ),
    GameBadge(
      id: 'kickstarter',
      title: 'Kickstarter',
      description: '2-day streak',
      iconPath: AppImages.pngkickstarter,
      requiredStreak: 2,
      message: 'You’ve begun your journey'
    ),
    GameBadge(
      id: 'consistent',
      title: 'Consistent',
      description: '7-day streak',
      iconPath: AppImages.pngConsistent,
      requiredStreak: 7,
    ),
    GameBadge(
      id: 'committed',
      title: 'Committed',
      description: '14-day streak',
      iconPath: AppImages.pngCommitted,
      requiredStreak: 14,
    ),
    GameBadge(
      id: 'habit_builder',
      title: 'Habit Builder',
      description: '21-day streak',
      iconPath: AppImages.pngHabitBuilder,
      requiredStreak: 21,
    ),
    GameBadge(
      id: 'winner',
      title: 'Winner',
      description: '30-day streak',
      iconPath: AppImages.winner,
      requiredStreak: 30,
    ),
    GameBadge(
      id: 'relentless',
      title: 'Relentless',
      description: '50-day streak',
      iconPath: AppImages.relenteless,
      requiredStreak: 50,
    ),
    GameBadge(
      id: 'unstoppable',
      title: 'Unstoppable',
      description: '75-day streak',
      iconPath: AppImages.unstoppable,
      requiredStreak: 75,
    ),
    GameBadge(
      id: 'habit_master',
      title: 'Habit Master',
      description: '100-day streak',
      iconPath: AppImages.habitmaster,
      requiredStreak: 100,
    ),
    GameBadge(
      id: 'iron_will',
      title: 'Iron Will',
      description: '150-day streak',
      iconPath: AppImages.rookieBadge,
      requiredStreak: 150,
    ),
    GameBadge(
      id: 'champion',
      title: 'Champion',
      description: '200-day streak',
      iconPath: AppImages.kickstarter,
      requiredStreak: 200,
    ),
    GameBadge(
      id: 'elite',
      title: 'Elite',
      description: '250-day streak',
      iconPath: AppImages.consistent,
      requiredStreak: 250,
    ),
    GameBadge(
      id: 'powerhouse',
      title: 'Powerhouse',
      description: '300-day streak',
      iconPath: AppImages.committed,
      requiredStreak: 300,
    ),
    GameBadge(
      id: 'vanguard',
      title: 'Vanguard',
      description: '365-day streak',
      iconPath: AppImages.committed,
      requiredStreak: 365,
    ),
    GameBadge(
      id: 'starterpack',
      title: 'Starter Pack',
      description: '400-day streak',
      iconPath: AppImages.winner,
      requiredStreak: 400,
    ),
    GameBadge(
      id: 'bigmover',
      title: 'Big Mover',
      description: '465-day streak',
      iconPath: AppImages.unstoppable,
      requiredStreak: 465,
    ),
    GameBadge(
      id: 'luckystreak',
      title: 'Lucky Streak',
      description: '500-day streak',
      iconPath: AppImages.luckystar,
      requiredStreak: 500,
    ),
    GameBadge(
      id: 'centurion',
      title: 'Centurion',
      description: '465-day streak',
      iconPath: AppImages.centurion,
      requiredStreak: 565,
    ),
  ];

  static final List<Milestone> initialMilestones = [
    Milestone(
      id: 'explorer',
      title: 'Explorer',
      description: 'Welcome',
      iconPath: AppImages.pngExplorer,
      requiredPoints: 250,
    ),
    Milestone(
      id: 'pathfinder',
      title: 'Pathfinder',
      description: '500 Points',
      iconPath: AppImages.pngPathfinder,
      requiredPoints: 500,
      message: 'You’ve begun your journey'
    ),
    Milestone(
      id: 'adventurer',
      title: 'Adventurer',
      description: '500 Points',
      iconPath: AppImages.pngAdventure,
      requiredPoints: 500,
      message: 'Consistency is your superpower'
    ),
    Milestone(
      id: 'challenger',
      title: 'Challenger',
      description: '700 Points',
      iconPath: AppImages.pngChallenger,
      requiredPoints: 1000,
    ),
    Milestone(
      id: 'warrior',
      title: 'Warrior',
      description: '2000 Points',
      iconPath: AppImages.pngWarrior,
      requiredPoints: 2000,
    ),
    Milestone(
      id: 'guardian',
      title: 'Guardian',
      description: '3000 Points',
      iconPath: AppImages.pngGuardian,
      requiredPoints: 3000,
    ),
    Milestone(
      id: 'conqueror',
      title: 'Conqueror',
      description: '5000 Points',
      iconPath: AppImages.conqueror,
      requiredPoints: 5000,
    ),
    Milestone(
      id: 'trailblazer',
      title: 'Trailblazer',
      description: '7000 Points',
      iconPath: AppImages.trailblazer,
      requiredPoints:7000,
    ),
    Milestone(
      id: 'achiever',
      title: 'Achiever',
      description: '9000 Points',
      iconPath: AppImages.achiever,
      requiredPoints: 9000,
    ),
    Milestone(
      id: 'champion_m',
      title: 'Champion',
      description: '12000 Points',
      iconPath: AppImages.explorer,
      requiredPoints: 12000,
    ),
    Milestone(
      id: 'hero',
      title: 'Hero',
      description: '14000 Points',
      iconPath: AppImages.pathfinder,
      requiredPoints:14000,
    ),
    Milestone(
      id: 'victor',
      title: 'Victor',
      description: '18000 Points',
      iconPath: AppImages.adventure,
      requiredPoints: 18000,
    ),
    Milestone(
      id: 'titan',
      title: 'Titan',
      description: '25000 Points',
      iconPath: AppImages.challenge,
      requiredPoints: 25000,
    ),
    Milestone(
      id: 'gladiator',
      title: 'Gladiator',
      description: '30000 Points',
      iconPath: AppImages.warrior,
      requiredPoints: 30000,
    ),
    Milestone(
      id: 'master',
      title: 'Master',
      description: '35000 Points',
      iconPath: AppImages.guardian,
      requiredPoints: 35000,
    ),
    Milestone(
      id: 'commander',
      title: 'Commander',
      description: '40000 Points',
      iconPath: AppImages.trailblazer,
      requiredPoints: 40000,
    ),
    Milestone(
      id: 'virtuoso',
      title: 'Virtuso',
      description: '45000 Points',
      iconPath: AppImages.adventure,
      requiredPoints: 45000,
    ),
    Milestone(
      id: 'legend',
      title: 'Legend',
      description: '50000 Points',
      iconPath: AppImages.trailblazer,
      requiredPoints: 50000,
    ),
  ];
  
}
