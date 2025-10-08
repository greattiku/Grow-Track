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
      description: '3-day streak',
      iconPath: AppImages.pngConsistent,
      requiredStreak: 3,
    ),
    GameBadge(
      id: 'committed',
      title: 'Committed',
      description: '4-day streak',
      iconPath: AppImages.pngCommitted,
      requiredStreak: 4,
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
      requiredPoints: 0,
    ),
    Milestone(
      id: 'pathfinder',
      title: 'Pathfinder',
      description: '50 Points',
      iconPath: AppImages.pngPathfinder,
      requiredPoints: 50,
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
      requiredPoints: 700,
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
      description: '2200 Points',
      iconPath: AppImages.pngGuardian,
      requiredPoints: 2200,
    ),
    Milestone(
      id: 'conqueror',
      title: 'Conqueror',
      description: '2500 Points',
      iconPath: AppImages.conqueror,
      requiredPoints: 2500,
    ),
    Milestone(
      id: 'trailblazer',
      title: 'Trailblazer',
      description: '2250 Points',
      iconPath: AppImages.trailblazer,
      requiredPoints:2250,
    ),
    Milestone(
      id: 'achiever',
      title: 'Achiever',
      description: '2500 Points',
      iconPath: AppImages.achiever,
      requiredPoints: 2500,
    ),
    Milestone(
      id: 'champion_m',
      title: 'Champion',
      description: '2650 Points',
      iconPath: AppImages.explorer,
      requiredPoints: 2650,
    ),
    Milestone(
      id: 'hero',
      title: 'Hero',
      description: '2800 Points',
      iconPath: AppImages.pathfinder,
      requiredPoints: 2800,
    ),
    Milestone(
      id: 'victor',
      title: 'Victor',
      description: '3000 Points',
      iconPath: AppImages.adventure,
      requiredPoints: 3000,
    ),
    Milestone(
      id: 'titan',
      title: 'Titan',
      description: '3400 Points',
      iconPath: AppImages.challenge,
      requiredPoints: 3400,
    ),
    Milestone(
      id: 'gladiator',
      title: 'Gladiator',
      description: '4000 Points',
      iconPath: AppImages.warrior,
      requiredPoints: 4000,
    ),
    Milestone(
      id: 'master',
      title: 'Master',
      description: '4650 Points',
      iconPath: AppImages.guardian,
      requiredPoints: 4650,
    ),
    Milestone(
      id: 'commander',
      title: 'Commander',
      description: '5350 Points',
      iconPath: AppImages.trailblazer,
      requiredPoints: 5350,
    ),
    Milestone(
      id: 'virtuoso',
      title: 'Virtuso',
      description: '6200 Points',
      iconPath: AppImages.adventure,
      requiredPoints: 6650,
    ),
    Milestone(
      id: 'legend',
      title: 'Legend',
      description: '7000 Points',
      iconPath: AppImages.trailblazer,
      requiredPoints: 7000,
    ),
  ];
  
}
