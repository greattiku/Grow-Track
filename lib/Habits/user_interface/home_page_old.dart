import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import '../../routes/pages_route.dart';
import '../controllers/bottom_nav_controller.dart';
import '../controllers/habit_controller.dart';
import '../models/habit_model.dart';

class HomePageOld extends StatelessWidget {
  HomePageOld({super.key});

  final habitCtrl = Get.find<HabitController>();
  final iconCtrl = Get.find<IconPickerController>();

  Color lighten(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    final hslLight = hsl.withLightness(
      (hsl.lightness + amount).clamp(0.0, 1.0),
    );
    return hslLight.toColor();
  }

  Color darken(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (habitCtrl.habits.isEmpty) {
        return Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${getGreeting()}, Andrew!',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 5),
              Text('Ready to build your first habit?'),
              Expanded(
                child: Center(
                  child: Column(
                    children: [
                      SvgPicture.asset(AppImages.homeImage),
                      Text(
                        'No habits yet',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const Text(
                        'Tap + to create your first habit and start tracking',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }

      // only first two habits
      final habits = habitCtrl.habits.take(2).toList();

      return ListView(
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            width: double.infinity,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
            child: Text(
              'Streaks and Progress charts are displayed here',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your Habits',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    final navCtrl = Get.find<BottomNavController>();
                    navCtrl.changePage(2); // switch to HabitsPage
                  },
                  child: Text(
                    "See More",
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...habits.map((habit) => _buildHabitCard(context, habit)),
        ],
      );
    });
  }

  /// Builds a single habit card (UI unchanged, just extracted).
  Widget _buildHabitCard(BuildContext context, Habit habit) {
    final record = habitCtrl.currentRecords[habit.id];
    final progress = record == null
        ? 0.0
        : habitCtrl.progressPercent(record, habit.targetAmount?? 0);

    final baseColor = Color(
      habit.colorValue ?? Colors.grey.shade400.toARGB32(),
    );

    final lighter = lighten(baseColor, 0.2);
    final darker = darken(baseColor, 0.34);
    final midShade = Color.lerp(lighter, darker, 0.1);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: midShade,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Color(
                habit.colorValue ?? Colors.grey.shade400.toARGB32(),
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              IconData(
                habit.iconCode ?? Icons.flag.codePoint,
                fontFamily: 'MaterialIcons',
              ),
              color: darker,
            ),
          ),
          const SizedBox(width: 12),
          // Title + progress
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + progress text
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        habit.title,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                    Text(
                      "${record?.achievedAmount ?? 0} / ${habit.targetAmount} ${habit.measurement}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                // Progress bar + %
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0, end: progress),
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                          builder: (context, value, _) =>
                              LinearProgressIndicator(
                                value: value,
                                color: darker,
                                backgroundColor: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                minHeight: 10,
                              ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "${(progress * 100).round()}%",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Stats row
                Row(
                  children: [
                    Icon(Icons.trending_up, size: 12),
                    Text(
                      "${record?.streakCount ?? 0} ${(record?.streakCount ?? 0) == 1 ? 'day' : 'days'}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(width: 30),
                    Icon(Icons.star, size: 12),
                    Text(
                      "${record?.points ?? 0} pts",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(width: 30),
                    Icon(Icons.calendar_today, size: 12),
                    Text(
                      habit.frequency.name[0].toUpperCase() +
                          habit.frequency.name.substring(1),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
