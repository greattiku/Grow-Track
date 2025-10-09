

import 'package:flutter/material.dart';
import 'package:smart_habit_tracker/Gamification/point_history.dart';
import 'package:smart_habit_tracker/Gamification/point_history_model.dart';
import 'package:smart_habit_tracker/utils/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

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
SizedBox(width: 35,),
          SizedBox(
            height: 56,
            child: VerticalDivider(color: _applyOpacity(theme.primaryColorDark, 0.8), width: 1)),

          // Right side of the card
          Padding(
            padding: const EdgeInsets.only(left: 15),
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
