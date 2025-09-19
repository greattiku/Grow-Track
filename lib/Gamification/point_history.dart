// lib/screens/point_history_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
class PointHistoryScreen extends StatefulWidget {
  const PointHistoryScreen({super.key});

  @override
  State<PointHistoryScreen> createState() => PointHistoryScreenState();
}

class PointHistoryScreenState extends State<PointHistoryScreen> {
  final PageController _pageController = PageController();
final gameController = Get.find<GameController>();

 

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

  @override
  Widget build(BuildContext context) {
 List<PointHistory> pointHistory =  [
PointHistory(
    weeklyTotal: 'Weekly total: ${gameController.weeklyPoints}',
    title: 'Total Coin Balance',
    total: '${gameController.totalPoints.value}',
    icon: AppImages.pngGoldCoin,
    todayPoints: '${gameController.todayPoints}',
   // bestStreak: gameController.bestStreak,
    // runneruUpHabit: "Singing",
    // runneruUpHabitPoint: 95,
  ),
  PointHistory(
    weeklyTotal: 'Weekly total: ${gameController.weeklyPoints}',
    title: 'Total Coin Balance',
    total: '${gameController.totalPoints.value}',
    icon: AppImages.pngGoldCoin,
    todayPoints: '${gameController.todayPoints}',
   // bestStreak: gameController.bestStreak,
    // runneruUpHabit: "Singing",
    // runneruUpHabitPoint: 95,
  )
  ];

 
    // _cardData = [
    //   {'title': 'Total Coin Balance', 'value': pointHistory.total.toString(), 'subtitle': 'Points'},
    //   {'title': 'Weekly Total', 'value': pointHistory.weeklyTotal.toString(), 'subtitle': 'Points'},
    //   {'title': 'Your best streak', 'value': '${pointHistory.bestStreak}-day', 'subtitle': 'Streak'},
    //   {'title': 'Runner up habit', 'value': pointHistory.runneruUpHabitPoint.toString(), 'subtitle': 'Points'},
    // ];
  

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon:  Icon(Icons.arrow_back,color: theme.colorScheme.secondary,),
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
            // The PageView for the swiping cards
            SizedBox(
              height: 150, // Adjust height as needed
              child: PageView.builder(
                controller: _pageController,
                itemCount: pointHistory.length,
                itemBuilder: (context, index) {
                  final data = pointHistory[index];
                  return PointHistoryCard(title: data.title, );
                },
              ),
            ),

            // The SmoothPageIndicator
            SmoothPageIndicator(
              controller: _pageController,
              count: pointHistory.length,
              onDotClicked: _onDotTapped,
              effect: const WormEffect(
                dotColor: Colors.grey,
                activeDotColor: Colors.blue,
                dotHeight: 8,
                dotWidth: 8,
                spacing: 4,
              ),
            ),

            const SizedBox(height: 16),

            // Recent Activities section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recent Activities', style: theme.textTheme.titleMedium),
                const Icon(Icons.sort),
              ],
            ),
            const SizedBox(height: 8),

            // The list of activities
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildActivityTile(
                      'Ride Bicycle', '11:00 AM', '+10 Pts', Icons.directions_bike),
                  _buildActivityTile(
                      'Daily login reward', '11:00 AM', '+100 Pts', Icons.card_giftcard),
                  _buildActivityTile('New Badge Unlocked', '11:00 AM',
                      '+10 Pts', Icons.workspace_premium),
                  _buildActivityTile(
                      'Read 10 pages', '11:00 AM', '+10 Pts', Icons.book),
                  _buildActivityTile(
                      'Daily Devotion', '11:00 AM', '+10 Pts', Icons.book_online),
                  _buildActivityTile(
                      'Eat Healthy', '11:00 AM', '+10 Pts', Icons.local_dining),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build a single card in the PageView
  // Widget _buildPointCard(BuildContext context,) {
  
  //   final theme = Theme.of(context);
  //   return Container(
  //     margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       color: theme.colorScheme.primary,
  //       borderRadius: BorderRadius.circular(16),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(weeklyTotal, style: theme.textTheme.bodySmall!.copyWith(color: Colors.white.withOpacity(0.7))),
  //         const SizedBox(height: 4),
  //         Text(title, style: theme.textTheme.bodySmall!.copyWith(color: Colors.white.withOpacity(0.7))),
  //         const SizedBox(height: 4),
  //         Row(
  //           crossAxisAlignment: CrossAxisAlignment.baseline,
  //           textBaseline: TextBaseline.alphabetic,
  //           children: [
  //             Text(icon),
  //             Text(value, style: theme.textTheme.headlineLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
  //             const SizedBox(width: 4),
  //             Text(subtitle, style: theme.textTheme.bodyMedium!.copyWith(color: Colors.white.withOpacity(0.7))),
  //           ],
  //         ),
  //         const SizedBox(height: 8),
  //         const Spacer(),
  //         Text(title, style: theme.textTheme.bodyLarge!.copyWith(color: Colors.white)),
  //       ],
  //     ),
  //   );
  // }

  // Helper method to build a single activity list tile
  Widget _buildActivityTile(
      String title, String time, String points, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text('Completed $time'),
      trailing: Text(points, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

class PointHistory {
  String? weeklyTotal;
  String? title;
  String? icon;
  String? total;
  String? yesterdayPoints;
  String? todayPoints;
  String? bestStreak;
  String? daysLeftForPerfectWeek;
  String? currentStreak;
  String? topHabitTitle;
  String? highestHabitPoint;
  String? runneruUpHabit;
  String? runneruUpHabitPoint;

  PointHistory({
    this.weeklyTotal,
    this.title,
    this.icon,
    this.total,
    this.yesterdayPoints,
    this.todayPoints,
    this.bestStreak,
    this.daysLeftForPerfectWeek,
    this.currentStreak,
    this.topHabitTitle,
    this.highestHabitPoint,
    this.runneruUpHabit,
    this.runneruUpHabitPoint,
  });

}

class PointHistoryCard extends StatelessWidget {
  PointHistoryCard({super.key,
 // required this.pointHistory,
      this.weeklyTotal,
    this.title,
    this.icon,
    this.total,
    this.yesterdayPoints,
    this.todayPoints,
    this.bestStreak,
    this.daysLeftForPerfectWeek,
    this.currentStreak,
    this.topHabitTitle,
    this.highestHabitPoint,
    this.runneruUpHabit,
    this.runneruUpHabitPoint,
  });
//final PointHistory pointHistory;
String? weeklyTotal;
  String? title;
  String? icon;
  String? total;
  String? yesterdayPoints;
  String? todayPoints;
  String? bestStreak;
  String? daysLeftForPerfectWeek;
  String? currentStreak;
  String? topHabitTitle;
  String? highestHabitPoint;
  String? runneruUpHabit;
  String? runneruUpHabitPoint;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
           margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      padding: const EdgeInsets.all(16),
      height: 105,
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}
