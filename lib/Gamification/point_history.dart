// lib/screens/point_history_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/utils/colors.dart';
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
    // A list of lists, where each inner list contains two PointHistory objects for one page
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
          yesterdayPoints:
              '${gameController.yesterdayPoints}+ more than yesterday',
          title: 'Points Earned Today',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
          todayPoints: '${gameController.todayPoints}',
          subTitlte: 'Points',
        ),
      ],
      // Add more pairs for other pages
      [
        PointHistory(
          title: 'Your best streak',
          bestStreak: '${gameController.bestStreak}-day',
          subTitlte: 'Streak',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
        PointHistory(
          daysLeftForPerfectWeek:
              'Almost a perfect week -${gameController.daysLeftForPerfectWeek}day left to fill',
          title: 'Current Streak',
          currentStreak: '${gameController.currentStreak}-day',
          subTitlte: 'Streak',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
      ],
      [
        PointHistory(
          title: 'Runner up Singing',
          // runneruUpHabit: '${gameController.runneruUpHabit.value}',
          // runneruUpHabitPoint: '${gameController.runneruUpHabitPoint.value}',
          subTitlte: 'Points',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
        PointHistory(
          title: 'Top Habit Reading',
          // topHabitTitle: '${gameController.topHabitTitle.value}',
          // highestHabitPoint: '${gameController.highestHabitPoint.value}',
          subTitlte: 'Points',
          icon: Image.asset(AppImages.pngGoldCoin, height: 34),
        ),
      ],
    ];

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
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
                Text('Recent Activities', style: theme.textTheme.titleMedium),
                const Icon(Icons.sort),
              ],
            ),
            const SizedBox(height: 8),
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



class PointHistoryCard extends StatelessWidget {
  const PointHistoryCard({
    super.key,
    required this.leftData,
    required this.rightData,
    required this.pageController,
    required this.pageCount,
    required this.onDotTapped,
  });

  final PointHistory leftData;
  final PointHistory rightData;
  final PageController pageController;
  final int pageCount;
  final Function(int) onDotTapped;
Color _applyOpacity(Color color, double opacity) {
  assert(opacity >= 0 && opacity <= 1);
  // convert to 0-255 alpha to avoid precision loss
  return color.withAlpha((opacity * 255).round());
}
  @override
  Widget build(BuildContext context) {
    
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child:
             Row(
              children: [
                // Left side of the card
                          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  leftData.weeklyTotal ??
                      leftData.yesterdayPoints ??
                      leftData.bestStreak ??
                      leftData.runneruUpHabit ??
                      '',
                  style: theme.textTheme.headlineMedium!.copyWith(
                    color: AppColors.whiteTextColor,
                      fontSize: 6,
                      fontWeight: FontWeight.w500
                  ),
                ),
                Text(
                  leftData.title ?? '',
                  style: theme.textTheme.headlineMedium!.copyWith(
                    color: AppColors.whiteTextColor,
                    fontSize: 10,
                      fontWeight: FontWeight.w500
                  ),
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                    if (leftData.icon != null) ...[leftData.icon!],
                    const SizedBox(width: 8),
                   Column(
                    children: [
                       Text(
                      leftData.total ??
                          leftData.bestStreak ??
                          leftData.runneruUpHabitPoint ??
                          '',
                      style: theme.textTheme.headlineMedium!.copyWith(
                        color: AppColors.whiteTextColor,
                        fontSize: 20,
                      fontWeight: FontWeight.w500
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      leftData.subTitlte ?? '',
                      style: theme.textTheme.headlineMedium!.copyWith(
                        color: AppColors.whiteTextColor,
                        fontSize: 12,
                      fontWeight: FontWeight.w500
                      ),
                    ),
                    ],
                   )
                  ],
                ),
              ],
            ),
          ),
SizedBox(width: 100,),
          SizedBox(
            height: 56,
            child: VerticalDivider(color: _applyOpacity(theme.primaryColorDark, 0.8), width: 1)),

          // Right side of the card
          Padding(
            padding: const EdgeInsets.only(left: 80),
            child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  rightData.weeklyTotal ??
                      rightData.yesterdayPoints ??
                      rightData.bestStreak ??
                      rightData.daysLeftForPerfectWeek ??
                      rightData.runneruUpHabit ??
                      '',
                  style: theme.textTheme.headlineMedium!.copyWith(
                    color: AppColors.whiteTextColor,
                    fontSize: 6,
                    fontWeight: FontWeight.w500
                  ),
                ),
                Text(
                  rightData.title ?? '',
                  style: theme.textTheme.headlineMedium!.copyWith(
                    color: AppColors.whiteTextColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w500
                  ),
                ),
                  SizedBox(height: 10,),
                Row(
                  children: [
                    if (rightData.icon != null) ...[rightData.icon!],
                    const SizedBox(width: 8),
                    Column(
                      children: [
                        Text(
                      rightData.total ??
                      rightData.todayPoints??
                          rightData.bestStreak ??
                          rightData.currentStreak ??
                          rightData.runneruUpHabitPoint ??
                          '',
                      style: theme.textTheme.headlineMedium!.copyWith(
                        color: AppColors.whiteTextColor,
                        fontSize: 20,
                    fontWeight: FontWeight.w500
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      rightData.subTitlte ?? '',
                      style: theme.textTheme.headlineMedium!.copyWith(
                        color: AppColors.whiteTextColor,
                        fontSize: 12,
                    fontWeight: FontWeight.w500
                      ),
                    ),
                      ],
                    )
                  ],
                ),
              ],
            ),
              ) ],
            ),
          ),
          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.center,
              child: SmoothPageIndicator(
                controller: pageController,
                count: pageCount,
                onDotClicked: onDotTapped,
                effect: WormEffect(
                  dotColor: AppColors.SecondryTextDark,
                  activeDotColor: AppColors.whiteTextColor,
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Ensure the PointHistory class is defined
class PointHistory {
  String? weeklyTotal;
  String? title;
  Widget? icon;
  String? total;
  String? subTitlte;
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
    this.subTitlte,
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