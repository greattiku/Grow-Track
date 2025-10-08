// lib/screens/point_history_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/game_log.dart';
import 'package:smart_habit_tracker/Gamification/point_history_card.dart';
import 'package:smart_habit_tracker/Gamification/point_history_model.dart';
import 'package:smart_habit_tracker/Gamification/recent_activities.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
import 'package:smart_habit_tracker/Habits/habit_model.dart';
import 'package:smart_habit_tracker/utils/colors.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';



enum SortOption {all, newest, highestPoints, habitOnly, gameOnly }

class PointHistoryScreen extends StatefulWidget {
  const PointHistoryScreen({super.key});

  @override
  State<PointHistoryScreen> createState() => _PointHistoryScreenState();
}

class _PointHistoryScreenState extends State<PointHistoryScreen> {
  final PageController _pageController = PageController();
  final gameController = Get.find<GameController>();
  final habitController = Get.find<HabitController>();


  SortOption _currentSort = SortOption.newest;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onDotTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeIn,
    );
  }



// List<RecentActivity> _buildRecentActivities() {
//   final activities = <RecentActivity>[];

//   for (final log in gameController.logs) {
//     if (log.points == 0) continue;

//     activities.add(RecentActivity(
//       title: log.source ?? 'dummy',
//       points: log.points ?? 0,
//       date: log.date ?? DateTime.now(),
//       source: log.source!.contains('habit') ? 'habit' : 'game',
//       icon: log.iconCode != null
//           ? IconData(log.iconCode!, fontFamily: log.iconFontFamily ?? 'MaterialIcons')
//           : null,
//       assetPath: log.assetPath,
//     ));

//   }
//  // ✅ Only pull from gameController.logs
//   for (final log in gameController.logs) {
//     if (log.points == null || log.points == 0) continue;

//     activities.add(RecentActivity(
//       title: log.source ?? 'Unknown',
//       points: log.points!,
//       date: log.date ?? DateTime.now(),
//       source: log.source ?? 'game',
//       icon: log.iconCode != null
//           ? IconData(log.iconCode!, fontFamily: log.iconFontFamily ?? 'MaterialIcons')
//           : null,
//       assetPath: log.assetPath,
//     ));
//   }
//   // apply sorting
//   switch (_currentSort) {
//     case SortOption.newest:
//       activities.sort((a, b) => b.date.compareTo(a.date));
//       break;
//     case SortOption.highestPoints:
//       activities.sort((a, b) => b.points.compareTo(a.points));
//       break;
//     case SortOption.habitOnly:
//       activities.retainWhere((a) => a.source == 'habit');
//       break;
//     case SortOption.gameOnly:
//       activities.retainWhere((a) => a.source == 'game');
//       break;
//   }

//   return activities;
// }
List<RecentActivity> _buildRecentActivities() {
  final activities = <RecentActivity>[];

  for (final log in gameController.logs) {
    if (log.points == null || log.points == 0) continue;

    final normalizedSource = (log.source?.contains('habit') ?? false)
        ? 'habit'
        : 'game';

    activities.add(RecentActivity(
      title: log.habitTitle ??
      log.source ?? 'Unknown',
      points: log.points!,
      date: log.date ?? DateTime.now(),
      source: normalizedSource, // ✅ consistent
      icon: log.iconCode != null
          ? IconData(log.iconCode!, fontFamily: log.iconFontFamily ?? 'MaterialIcons')
          : null,
      assetPath: log.assetPath,
    ));
  }
  

  // apply sorting
  switch (_currentSort) {
    case SortOption.all:
    break;
    case SortOption.newest:
      activities.sort((a, b) => b.date.compareTo(a.date));
      break;
    case SortOption.highestPoints:
      activities.sort((a, b) => b.points.compareTo(a.points));
      break;
    case SortOption.habitOnly:
      activities.retainWhere((a) => a.source == 'habit');
      break;
    case SortOption.gameOnly:
      activities.retainWhere((a) => a.source == 'game');
      break;
  }

  return activities;
  
}


  void _showSortMenu() async {
    final selected = await showMenu<SortOption>(
      color: Theme.of(context).colorScheme.surface,
      context: context,
      position: const RelativeRect.fromLTRB(100, 80, 16, 0),
      items: [
         PopupMenuItem(
          value: SortOption.all,
          child: Text('Show All',style: TextStyle(color: Theme.of(context).colorScheme.onSecondary),),
        ),
         PopupMenuItem(
          value: SortOption.newest,
          child: Text('Newest First',style: TextStyle(color: Theme.of(context).colorScheme.onSecondary),),
        ),
         PopupMenuItem(
          value: SortOption.highestPoints,
          child: Text('Highest Points',style: TextStyle(color: Theme.of(context).colorScheme.onSecondary),),
        ),
         PopupMenuItem(
          value: SortOption.habitOnly,
          child: Text('Habit Only',style: TextStyle(color: Theme.of(context).colorScheme.onSecondary),),
        ),
         PopupMenuItem(
          value: SortOption.gameOnly,
          child: Text('Game Only',style: TextStyle(color: Theme.of(context).colorScheme.onSecondary),),
        ),
      ],
    );

    if (selected != null) {
      setState(() => _currentSort = selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final recentActivities = _buildRecentActivities();

    List<List<PointHistory>> pageData = [
      [
        PointHistory(
          weeklyTotal: 'Weekly total: ${gameController.weeklyPoints} pts',
          title: 'Total Coin Balance',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
          total: '${gameController.totalPoints.value}',
          subTitlte: 'Points',
        ),
        PointHistory(
          yesterdayPoints: gameController.pointsMoreThanYesterday > 0
              ? '+${gameController.pointsMoreThanYesterday} more than yesterday'
              : '0 points earned more than yesterday',
          title: 'Points Earned Today',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
          todayPoints: '${gameController.todayPoints}',
          subTitlte: 'Points',
        ),
      ],
      [
        PointHistory(
          title: 'Your best streak',
          bestStreak: '${gameController.bestStreak}-day',
          subTitlte: 'Streak',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
        PointHistory(
          daysLeftForPerfectWeek:
              'Almost a perfect week- ${gameController.daysLeftForPerfectWeek}days left ',
          title: 'Current Streak',
          currentStreak: '${gameController.currentStreak}-day',
          subTitlte: 'Streak',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
      ],
      [
        PointHistory(
          habitTitle: 'Weekly total: ${gameController.weeklyHabitPoints}',
          title: 'Total Habit Points:',
          habitTitleTotal: '${gameController.totalHabitPoints}',
          subTitlte: 'Points',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
        PointHistory(
          title: 'Today\'s Habit Points:',
          topHabitPoint: '${gameController.dailyHabitPoints}',
          subTitlte: 'Points',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
      ],
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSecondary),
        ),
        title: Text('Point History', style: theme.textTheme.titleLarge),
        centerTitle: true,
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            SizedBox(
              height: 150,
              child: PageView.builder(
                controller: _pageController,
                itemCount: pageData.length,
                itemBuilder: (context, index) {
                  final pageItems = pageData[index];
                  return PointHistoryCard(
                    leftData: pageItems[0],
                    rightData: pageItems[1],
                    pageController: _pageController,
                    pageCount: pageData.length,
                    onDotTapped: _onDotTapped,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text('Recent Activities', style: theme.textTheme.titleMedium),
                ),
                IconButton(
                  icon: const Icon(Icons.sort),
                  onPressed: _showSortMenu,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: recentActivities.length,
                itemBuilder: (context, index) {
                  final activity = recentActivities[index];
                  return ListTile(
                    leading: Container(
                      height: 46,
                      width: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: theme.colorScheme.surface
                      ),
                      child:_buildActivityIcon(activity),
                      //  activity.assetPath.endsWith('.svg')
                      //     ? SvgPicture.asset(activity.assetPath, height: 28, width: 28)
                      //     : Image.asset(activity.assetPath, height: 28, width: 28),

//                       return ListTile(
//   leading: _buildLogIcon(log.assetPath),
//   title: Text(log.source ?? ''),
//   subtitle: Text('${log.points} pts'),
// );
                    ),
                    title: Text(activity.title,style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 12
                    ),),
                    subtitle: Text('Completed ${_formatTime(activity.date)}',style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 12
                    ),),
                     trailing: SizedBox(
    width: 80, // Adjust this width as needed to fit your content
    child: Row(
      mainAxisSize: MainAxisSize.min, // Use min to let the Row shrink to its children's size
      children: [
        SvgPicture.asset(AppImages.goldCoin, height: 19),
        Text(
          activity.points > 0
          ?
          '+${activity.points} Pts'
          :'${activity.points} Pts',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 12
          ),
        ),
      ],
    ),
  ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }

String _formatTime(DateTime date) {
  final hour = date.hour % 12 == 0 ? 12 : date.hour % 12; // convert 0,12 -> 12
  final minute = date.minute.toString().padLeft(2, '0');
  final period = date.hour < 12 ? 'AM' : 'PM';
  return '$hour:$minute $period';
}

Widget _buildActivityIcon(RecentActivity activity) {
  if (activity.icon != null) {print('ativity title${activity.title}====');
    return Icon(activity.icon, size: 28);
  }

  if (activity.assetPath != null) {
    if (activity.assetPath!.endsWith('.svg')) {
      return SvgPicture.asset(activity.assetPath!, height: 28, width: 28);
    } else {
      return Image.asset(activity.assetPath!, height: 28, width: 28);
    }
  }

  // fallback
  return const Icon(Icons.help_outline, size: 28);
}

}
