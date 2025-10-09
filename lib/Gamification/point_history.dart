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
import 'package:smart_habit_tracker/utils/colors.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// class PointHistoryScreen extends StatefulWidget {
//   const PointHistoryScreen({super.key});

//   @override
//   State<PointHistoryScreen> createState() => PointHistoryScreenState();
// }

// class PointHistoryScreenState extends State<PointHistoryScreen> {
//   final PageController _pageController = PageController();
//   final gameController = Get.find<GameController>();

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   void _onDotTapped(int index) {
//     _pageController.animateToPage(
//       index,
//       duration: const Duration(milliseconds: 400),
//       curve: Curves.easeIn,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     // A list of lists, where each inner list contains two PointHistory objects for one page
//     List<List<PointHistory>> pageData = [
//       [
//         PointHistory(
//           weeklyTotal: 'Weekly total: ${gameController.weeklyPoints} pts',
//           title: 'Total Coin Balance',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//           total: '${gameController.totalPoints.value}',
//           subTitlte: 'Points',
//         ),
//       PointHistory(
//   yesterdayPoints: gameController.pointsMoreThanYesterday > 0
//       ? '+${gameController.pointsMoreThanYesterday} more than yesterday'
//       : '0 points earned more than yesterday',
//   title: 'Points Earned Today',
//   icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//   todayPoints: '${gameController.todayPoints}',
//   subTitlte: 'Points',
// ),

//       ],
//       // Add more pairs for other pages
//       [
//         PointHistory(
//           title: 'Your best streak',
//           bestStreak: '${gameController.bestStreak}-day',
//           subTitlte: 'Streak',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//         ),
//         PointHistory(
//           daysLeftForPerfectWeek:
//               'Almost a perfect week -${gameController.daysLeftForPerfectWeek}days left to fill',
//           title: 'Current Streak',
//           currentStreak: '${gameController.currentStreak}-day',
//           subTitlte: 'Streak',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//         ),
//       ],
//       [
//         PointHistory(
//           title: 'Runner up Singing',
//           // runneruUpHabit: '${gameController.runneruUpHabit.value}',
//           // runneruUpHabitPoint: '${gameController.runneruUpHabitPoint.value}',
//           subTitlte: 'Points',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//         ),
//         PointHistory(
//           title: 'Top Habit Reading',
//           // topHabitTitle: '${gameController.topHabitTitle.value}',
//           // highestHabitPoint: '${gameController.highestHabitPoint.value}',
//           subTitlte: 'Points',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//         ),
//       ],
//     ];

//     final theme = Theme.of(context);

//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(Icons.arrow_back, color: theme.colorScheme.secondary),
//         ),
//         title: Text('Point History', style: theme.textTheme.titleLarge),
//         centerTitle: true,
//         backgroundColor: theme.scaffoldBackgroundColor,
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           children: [
//             SizedBox(
//               height: 150,
//               child: PageView.builder(
//                 controller: _pageController,
//                 itemCount: pageData.length,
//                 itemBuilder: (context, index) {
//                   final pageItems = pageData[index];
//                   return PointHistoryCard(
//                     leftData: pageItems[0],
//                     rightData: pageItems[1],
//                     pageController: _pageController,
//                     pageCount: pageData.length,
//                     onDotTapped: _onDotTapped,
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('Recent Activities', style: theme.textTheme.titleMedium),
//                 const Icon(Icons.sort),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Expanded(
//               child: ListView(
//                 padding: EdgeInsets.zero,
//                 children: [
//                   _buildActivityTile(
//                       'Ride Bicycle', '11:00 AM', '+10 Pts', Icons.directions_bike),
//                   _buildActivityTile(
//                       'Daily login reward', '11:00 AM', '+100 Pts', Icons.card_giftcard),
//                   _buildActivityTile('New Badge Unlocked', '11:00 AM',
//                       '+10 Pts', Icons.workspace_premium),
//                   _buildActivityTile(
//                       'Read 10 pages', '11:00 AM', '+10 Pts', Icons.book),
//                   _buildActivityTile(
//                       'Daily Devotion', '11:00 AM', '+10 Pts', Icons.book_online),
//                   _buildActivityTile(
//                       'Eat Healthy', '11:00 AM', '+10 Pts', Icons.local_dining),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildActivityTile(
//       String title, String time, String points, IconData icon) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.blue),
//       title: Text(title),
//       subtitle: Text('Completed $time'),
//       trailing: Text(points, style: const TextStyle(fontWeight: FontWeight.bold)),
//     );
//   }
// }



// // lib/screens/point_history_screen.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:smart_habit_tracker/Gamification/game_controller.dart';
// import 'package:smart_habit_tracker/Gamification/point_history_card.dart';
// import 'package:smart_habit_tracker/Gamification/point_history_model.dart';
// import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
// import 'package:smart_habit_tracker/utils/colors.dart';
// import 'package:smart_habit_tracker/utils/images.dart';

// class PointHistoryScreen extends StatefulWidget {
//   const PointHistoryScreen({super.key});

//   @override
//   State<PointHistoryScreen> createState() => _PointHistoryScreenState();
// }

// class _PointHistoryScreenState extends State<PointHistoryScreen> {
//   final PageController _pageController = PageController();
//   final gameController = Get.find<GameController>();
//   final habitController = Get.find<HabitController>();

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   void _onDotTapped(int index) {
//     _pageController.animateToPage(
//       index,
//       duration: const Duration(milliseconds: 400),
//       curve: Curves.easeIn,
//     );
//   }

 
//   /// Merge Game logs + Habit records into one feed
//   List<RecentActivity> getUnifiedFeed() {
//   List<RecentActivity> feed = [];

//   // Add GameController logs
//   for (var log in gameController.logs) {
//     if (log.date != null && log.points != null) {
//       feed.add(RecentActivity(
//         title: log.source ?? "Activity",
//         points: log.points!,
//         date: log.date!,
//         icon: Icons.card_giftcard, // fallback icon for logs
//         source: log.source ?? "Game Log",
//       ));
//     }
//   }

//   // Add HabitController completed records
//   for (var record in habitController.currentRecords.values) {
//     if (record.achieved && record.points > 0) {
//       final habit = habitController.findHabit(record.habitId);
//       feed.add(RecentActivity(
//         title: habit?.title ?? "Habit",
//         points: record.points,
//         date: record.periodStart,
//         icon: habit?.iconCode != null
//             ? IconData(habit!.iconCode!, fontFamily: 'MaterialIcons')
//             : Icons.check_circle,
//         source: habit?.title ?? "Habit",
//       ));
//     }
//   }

//   // Sort newest first
//   feed.sort((a, b) => b.date.compareTo(a.date));

//   return feed;
// }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final unifiedFeed = getUnifiedFeed();

//     // PageView cards data
//     List<List<PointHistory>> pageData = [
//       [
//         PointHistory(
//           weeklyTotal: 'Weekly total: ${gameController.weeklyPoints} pts',
//           title: 'Total Coin Balance',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//           total: '${gameController.totalPoints.value}',
//           subTitlte: 'Points',
//         ),
//         PointHistory(
//           yesterdayPoints: gameController.pointsMoreThanYesterday > 0
//               ? '+${gameController.pointsMoreThanYesterday} more than yesterday'
//               : '0 points earned more than yesterday',
//           title: 'Points Earned Today',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//           todayPoints: '${gameController.todayPoints}',
//           subTitlte: 'Points',
//         ),
//       ],
//       [
//         PointHistory(
//           title: 'Your best streak',
//           bestStreak: '${gameController.bestStreak}-day',
//           subTitlte: 'Streak',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//         ),
//         PointHistory(
//           daysLeftForPerfectWeek:
//               'Almost a perfect week - ${gameController.daysLeftForPerfectWeek} days left to fill',
//           title: 'Current Streak',
//           currentStreak: '${gameController.currentStreak}-day',
//           subTitlte: 'Streak',
//           icon: Image.asset(AppImages.pngGoldCoin, height: 34),
//         ),
//       ],
//     ];

//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: Get.back,
//           icon: Icon(Icons.arrow_back, color: theme.colorScheme.secondary),
//         ),
//         title: Text('Point History', style: theme.textTheme.titleLarge),
//         centerTitle: true,
//         backgroundColor: theme.scaffoldBackgroundColor,
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           children: [
//             SizedBox(
//               height: 150,
//               child: PageView.builder(
//                 controller: _pageController,
//                 itemCount: pageData.length,
//                 itemBuilder: (context, index) {
//                   final pageItems = pageData[index];
//                   return PointHistoryCard(
//                     leftData: pageItems[0],
//                     rightData: pageItems[1],
//                     pageController: _pageController,
//                     pageCount: pageData.length,
//                     onDotTapped: _onDotTapped,
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('Recent Activities', style: theme.textTheme.titleMedium),
//                 const Icon(Icons.sort),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: unifiedFeed.length,
//                 itemBuilder: (context, index) {
//                   final activity = unifiedFeed[index];
//                   return ListTile(
//                     leading: log.assetPath!.endsWith('.svg')
//     ? SvgPicture.asset(log.assetPath!, height: 24, width: 24)
//     : Image.asset(log.assetPath!, height: 24, width: 24),

//                     title: Text(activity.title),
//                     subtitle: Text(
//                       'Completed ${DateFormat.jm().format(activity.date)}',
//                     ),
//                     trailing: Text(
//                       '+${activity.points} Pts',
//                       style: const TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



// List<RecentActivity> getUnifiedFeed() {
//   final gameController = Get.find<GameController>();
//   final habitController = Get.find<HabitController>();

//   List<RecentActivity> feed = [];

//   // 1️⃣ Add GameController logs
//   for (var log in gameController.logs) {
//     if (log.date != null && log.points != null) {
//       feed.add(RecentActivity(
//         title: log.source ?? "Activity",
//         points: log.points!,
//         date: log.date!,
//         icon: Icons.card_giftcard, // use a default or map per source
//         source: "gamification",
//       ));
//     }
//   }

//   // 2️⃣ Add HabitController completed records
//   for (var record in habitController.currentRecords.values) {
//     if (record.achieved && record.points > 0) {
//       final habit = habitController.findHabit(record.habitId);
//       feed.add(RecentActivity(
//         title: habit?.title ?? "Habit",
//         points: record.points,
//         date: record.periodStart,
//         icon: Icons.check_circle, // you can map habit.iconCode if you like
//         source: "habit",
//       ));
//     }
//   }

//   // 3️⃣ Sort by date descending (newest first)
//   feed.sort((a, b) => b.date.compareTo(a.date));

//   return feed;
// }




enum SortOption { newest, highestPoints, habitOnly, gameOnly }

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

  List<RecentActivity> _buildRecentActivities() {
    final activities = <RecentActivity>[];

    // Habit logs
    for (final record in habitController.currentRecords.values) {
      final habit = habitController.findHabit(record.habitId);
      if (habit == null || record.points == 0) continue;

      activities.add(RecentActivity(
        title: habit.title,
        points: record.points,
        date: record.periodStart,
        source: 'habit',
        assetPath: habit.iconCode != null
            ? 'assets/icons/${habit.title.toLowerCase().replaceAll(' ', '_')}.png'
            : AppImages.pngGoldCoin,
      ));
    }

    // Game logs
    for (final log in gameController.logs) {
      if (log.points == null || log.points == 0) continue;

final assetPath = log.assetPath;

      activities.add(RecentActivity(
        title: log.source ?? 'Unknown',
        points: log.points!,
        date: log.date ?? DateTime.now(),
        source: log.source ?? 'game',
        assetPath: assetPath ?? '',
      ));
    }

    // Apply sorting/filtering
    switch (_currentSort) {
      case SortOption.newest:
        activities.sort((a, b) => b.date.compareTo(a.date));
        break;
      case SortOption.highestPoints:
        activities.sort((a, b) => b.points.compareTo(a.points));
        break;
      case SortOption.habitOnly:
        activities.retainWhere((a) => a.source == 'habit');
        activities.sort((a, b) => b.date.compareTo(a.date));
        break;
      case SortOption.gameOnly:
        activities.retainWhere((a) => a.source != 'habit');
        activities.sort((a, b) => b.date.compareTo(a.date));
        break;
    }

    return activities;
  }

  void _showSortMenu() async {
    final selected = await showMenu<SortOption>(
      context: context,
      position: const RelativeRect.fromLTRB(100, 80, 16, 0),
      items: [
        const PopupMenuItem(
          value: SortOption.newest,
          child: Text('Newest First'),
        ),
        const PopupMenuItem(
          value: SortOption.highestPoints,
          child: Text('Highest Points'),
        ),
        const PopupMenuItem(
          value: SortOption.habitOnly,
          child: Text('Habit Only'),
        ),
        const PopupMenuItem(
          value: SortOption.gameOnly,
          child: Text('Game Only'),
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
          title: 'Runner up Singing',
          subTitlte: 'Points',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
        PointHistory(
          title: 'Top Habit Reading',
          subTitlte: 'Points',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
      ],
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.secondary),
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
                      child: activity.assetPath.endsWith('.svg')
                          ? SvgPicture.asset(activity.assetPath, height: 28, width: 28)
                          : Image.asset(activity.assetPath, height: 28, width: 28),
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
          '+${activity.points} Pts',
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
//             Expanded(
//   child: ListView.builder(
//     padding: EdgeInsets.zero,
//     itemCount: recentActivities.length,
//     itemBuilder: (context, index) {
//       final activity = recentActivities[index];

//       // Use the assetPath directly from your log
//       final imageWidget = activity.assetPath != null
//           ? SvgPicture.asset(activity.assetPath, height: 34)
//           : const SizedBox.shrink(); // fallback if no image

//       return ListTile(
//         leading: imageWidget,
//         title: Text(activity.title),
//         subtitle: Text(
//             'Completed ${DateFormat.jm().format(activity.date)}'),
//         trailing: Text(
//           '+${activity.points} Pts',
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//       );
//     },
//   ),
// ),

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
}
