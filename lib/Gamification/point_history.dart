// lib/screens/point_history_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/game_log.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// lib/screens/point_history_screen.dart
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PointHistoryScreen extends StatefulWidget {
  const PointHistoryScreen({super.key});

  @override
  State<PointHistoryScreen> createState() => _PointHistoryScreenState();
}

class _PointHistoryScreenState extends State<PointHistoryScreen> {
  final PageController _pageController = PageController();



  final game = Get.find<GameController>();

 
  // Placeholder data for the cards in the slider
  final List<Map<String, String>> _cardData = [
    {'title': 'Total Coin Balance', 'value': '5000', 'subtitle': 'Points'},
    {'title': 'Your best streak', 'value': '32-day', 'subtitle': 'Streak'},
    {'title': 'Top Habit Reading', 'value': '95', 'subtitle': 'Points'},
  ];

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
    final List<PointHistory> pointHistory = [
  // Card 1: Weekly total + Today vs Yesterday
  PointHistory(
    weeklyTotal: game.weeklyPoints,
    todayPoints: game.todayPoints,
    yesterdayPoints: game.yesterdayPoints,
    total: game.totalPoints.value,
  ),

  // Card 2: Best streak + Current streak
  PointHistory(
    bestStreak: game.bestStreak , // you can calculate max streak from logs if not stored
    currentStreak: game.dailyClaim.value?.consecutiveDays ?? 0,
    daysLeftForPerfectWeek: game.daysLeftForPerfectWeek,
  ),

  // Card 3: Top/Runner-up habit (leave empty for now, we’ll fill later)
  PointHistory(
    topHabitTitle: null,
    highestHabitPoint: null,
    runneruUpHabit: null,
    runneruUpHabitPoint: null,
  ),
];


    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // Handle back button
          },
          icon:  Icon(Icons.arrow_back,color: theme.colorScheme.onSecondary,),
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
                itemCount: _cardData.length,
                itemBuilder: (context, index) {
                  final data = _cardData[index];
                  return _buildPointCard(
                    context,
                    data['title']!,
                    data['value']!,
                    data['subtitle']!,
                  );
                },
              ),
            ),

            // The SmoothPageIndicator
            SmoothPageIndicator(
              controller: _pageController,
              count: _cardData.length,
              onDotClicked: _onDotTapped, // This is the new part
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
  Widget _buildPointCard(
      BuildContext context, String title, String value, String subtitle) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('You have earned today', style: theme.textTheme.bodySmall!.copyWith(color: Colors.white.withOpacity(0.7))),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: theme.textTheme.headlineLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(width: 4),
              Text(subtitle, style: theme.textTheme.bodyMedium!.copyWith(color: Colors.white.withOpacity(0.7))),
            ],
          ),
          const SizedBox(height: 8),
          const Spacer(),
          Text(title, style: theme.textTheme.bodyLarge!.copyWith(color: Colors.white)),
        ],
      ),
    );
  }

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
  int? weeklyTotal;
  String? icon;
  int? total;
  int? yesterdayPoints;
  int? todayPoints;
  int? bestStreak;
  int? daysLeftForPerfectWeek;
  int? currentStreak;
  String? topHabitTitle;
  int? highestHabitPoint;
  String? runneruUpHabit;
  int? runneruUpHabitPoint;

  PointHistory({
    this.weeklyTotal,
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
