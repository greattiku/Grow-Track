import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smart_habit_tracker/Habits/models/habit_log.dart';
import '../../controllers/theme_controller.dart';
import '../controllers/habit_controller.dart';
import '../models/habit_model.dart';
import 'habits_list_view.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

final habitCtrl = Get.find<HabitController>();

class _ProgressPageState extends State<ProgressPage> {
  List<FlSpot> _buildWeeklySpots(HabitController habitCtrl) {
    final habits = habitCtrl.habits
        .where((h) => h.frequency == HabitFrequency.weekly)
        .toList();

    final spots = <FlSpot>[];

    for (int i = 0; i < habits.length; i++) {
      final habit = habits[i];

      // 👇 grab latest record (already contains streak)
      final record = habitCtrl.getLatestRecord(habit.id);

      final streak = record?.streakCount ?? 0;

      // each streak = 15 points
      final scaledY = streak * 15.0;

      spots.add(FlSpot(i.toDouble(), scaledY));
    }

    return spots;
  }

  List<FlSpot> _buildMonthlySpots(HabitController habitCtrl) {
    final habits = habitCtrl.habits
        .where((h) => h.frequency == HabitFrequency.monthly)
        .toList();

    final spots = <FlSpot>[];

    for (int i = 0; i < habits.length; i++) {
      final habit = habits[i];

      // 👇 grab latest record (already contains streak)
      final record = habitCtrl.getLatestRecord(habit.id);

      final streak = record?.streakCount ?? 0;

      // each streak = 15 points
      final scaledY = streak * 15.0;

      spots.add(FlSpot(i.toDouble(), scaledY));
    }

    return spots;
  }

  Color darken(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  Color lighten(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    return hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0)).toColor();
  }

  String selectedValue = "Today";

  final List<String> options = ["Today", "Yesterday"];
  String selectedValue2 = "This Week";
  final List<String> options2 = ["This Week", "Last Week"];
  String selectedValue3 = "Sep";
  final List<String> options3 = ["Sep", "Augt"];

  int _selectedIndex = 0; // 0 = daily, 1 = weekly, 2 = monthly,

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Column(
        children: [
          const SizedBox(height: 8),

          //Segmented Control (ToggleButtons)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.onSurface,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ToggleButtons(
              borderRadius: BorderRadius.circular(12),
              fillColor: Theme.of(context).colorScheme.primary,
              // selected background
              selectedColor: Colors.white,
              // selected text
              // unselected text
              isSelected: [
                _selectedIndex == 0,
                _selectedIndex == 1,
                _selectedIndex == 2,
              ],
              onPressed: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              constraints: const BoxConstraints(minHeight: 48, minWidth: 100),
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text("Daily", style: TextStyle(fontSize: 16)),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text("Weekly", style: TextStyle(fontSize: 16)),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text("Monthly", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          //Tab Views replacement
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: [
                _buildDailyTab(context),
                _buildWeeklyTab(context),
                _buildMonthlyTab(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- Daily Tab ----------------
  Widget _buildDailyTab(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final isDarkMode = themeController.isDarkMode.value;
    return Obx(() {
      final dailyHabits = habitCtrl.dailyHabits;
      final dailyRecords = habitCtrl.currentRecords.values
          .where(
            (r) =>
                habitCtrl.findHabit(r.habitId)?.frequency ==
                HabitFrequency.daily,
          )
          .toList();
      final progress = dailyRecords.isNotEmpty
          ? dailyRecords.where((r) => r.achieved == true).length /
                dailyRecords.length
          : 0.0;
      //final progress = habitCtrl.calculateProgress(dailyRecords);

      if (dailyHabits.isEmpty) {
        return const Center(child: Text("No daily habits yet"));
      }

      return SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              "You're on track 💪",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text(
              "Another check keeps the streak alive",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "${(progress * 100).toStringAsFixed(0)}%",
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 24,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'habit success',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 14
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: SizedBox(
                      width: 140,
                      height: 38,
                      child: DropdownButtonFormField<String>(
                        value: selectedValue,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                        ),
                        items: options.map((day) {
                          return DropdownMenuItem(
                            value: day,
                            child: Text(
                              day,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value!;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Circular progress
            SizedBox(
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      centerSpaceRadius: 80,
                      sectionsSpace: 20,
                      startDegreeOffset: -90,
                      sections: _buildDailyPieChartData(
                        dailyHabits,
                        dailyRecords,
                      ),
                    ),
                  ),
                  Container(
                    height: 110,
                    width: 110,
                    // padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    decoration: BoxDecoration(
                      color: isDarkMode? Color(0xFf1D4ED8)
                          :Color(0xFF6888E5),
                      borderRadius: BorderRadius.circular(80),
                        border: Border.all(color: isDarkMode? Colors.white
                            :Color(0xFF6888E5))
                    ),
                    // Percentage Text
                    child: Center(
                      child: Text(
                        "${(progress * 100).toStringAsFixed(0)}%",
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () =>
                  HabitListView(habits: habitCtrl.dailyHabits, readOnly: true),
            ),
          ],
        ),
      );
    });
  }

  List<PieChartSectionData> _buildDailyPieChartData(
    List<Habit> habits,
    List<HabitRecord> records,
  ) {
    if (habits.isEmpty) {
      return [
        PieChartSectionData(
          color: Colors.grey.shade200,
          value: 1,
          title: '',
          radius: 15,
          showTitle: false,
        ),
      ];
    }

    double totalHabits = habits.length.toDouble();
    double completedHabits = 0;

    final sections = <PieChartSectionData>[];

    for (var habit in habits) {
      final baseColor = Color(habit.colorValue ?? Colors.grey.shade400.value);
      final lighter = lighten(baseColor, 0.2);
      final record = records.firstWhereOrNull((r) => r.habitId == habit.id);
      final isCompleted = record?.achieved ?? false;

      if (isCompleted) {
        completedHabits++;
        sections.add(
          PieChartSectionData(
            color: baseColor,
            value: 1,
            title: '',
            radius: 15,
            showTitle: false,
          ),
        );
      } else {
        sections.add(
          PieChartSectionData(
            color: lighter,
            value: 1,
            title: '',
            radius: 15,
            showTitle: false,
          ),
        );
      }
    }

    // Calculate uncompleted portion to fill the circle
    final uncompletedValue = totalHabits - completedHabits;
    if (uncompletedValue > 0) {
      // Add a single gray section for all uncompleted habits
      sections.insert(
        0,
        PieChartSectionData(
          color: Theme.of(context).colorScheme.primary,
          value: uncompletedValue,
          title: '',
          radius: 15,
          showTitle: false,
        ),
      );
    }

    return sections;
  }

  /// ---------------- Weekly Tab ----------------
  Widget _buildWeeklyTab(BuildContext context) {
    return Obx(() {
      final weeklyHabits = habitCtrl.habits
          .where((h) => h.frequency == HabitFrequency.weekly)
          .toList();

      final weeklyRecords = habitCtrl.currentRecords.values
          .where(
            (r) =>
                habitCtrl.findHabit(r.habitId)?.frequency ==
                HabitFrequency.weekly,
          )
          .toList();
      final progress = habitCtrl.calculateProgress(weeklyRecords);

      if (weeklyHabits.isEmpty) {
        return const Center(child: Text("No weekly habits yet"));
      }

      return SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              "Solid, You crushed the 7-days Streak.",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text("Keep going!", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "${(progress * 100).toStringAsFixed(0)}%",
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                               fontWeight: FontWeight.w700,
                              fontSize: 24,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'habit success',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 14
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right:10),
                    child: SizedBox(
                      width: 140,
                      height: 38,
                      child: DropdownButtonFormField<String>(
                        value: selectedValue2,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                        ),
                        items: options2.map((day) {
                          return DropdownMenuItem(
                            value: day,
                            child: Text(
                              day,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedValue2 = value!;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            // Line Chart
            SizedBox(
                height: 250,
                width: 400,
                child: LineChart(
                  LineChartData(
                    minY: 0,
                    maxY: 50, //force Y-axis to go up to 50
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        axisNameSize: 20, //increases reserved space for "Habits"
                        axisNameWidget: Text("Habits",
                            style: Theme
                                .of(context)
                                .textTheme
                                .labelLarge),
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 35, //leaves space for labels
                          interval: 1, // <-- ensure 1 label per habit
                          getTitlesWidget: (value, meta) {
                            final habits = habitCtrl.habits
                                .where((h) =>
                            h.frequency == HabitFrequency.weekly)
                                .toList();

                          if (value.toInt() < 0 ||
                              value.toInt() >= habits.length) {
                            return const SizedBox.shrink();
                          }

                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              habits[value.toInt()].title, // habit title
                              style: const TextStyle(fontSize: 12),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      axisNameSize: 30,
                      axisNameWidget: Text(
                        "Streak",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          // show streak steps in 15s
                          return Text("${(value / 20).toInt()}");
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    for (int i = 0; i < weeklyHabits.length; i++)
                      LineChartBarData(
                        spots: _buildWeeklySpots(habitCtrl),
                        isCurved: true,
                        barWidth: 3,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) {
                            final habitColor = Color(
                              weeklyHabits[index].colorValue!,
                            );
                            final darker = darken(habitColor, 0.34);
                            return FlDotCirclePainter(
                              radius: 5,
                              color: habitColor,
                              strokeWidth: 1.5,
                              strokeColor: habitColor,
                            );
                          },
                        ),
                        color: Colors.blue,
                      ),
                      
                  ]
                  ),
                )
            ),
            const SizedBox(height: 20,),

            Obx(() {
              return HabitListView(
                habits: habitCtrl.weeklyHabits,
                readOnly: true,
              );
            }),
          ],
        ),
      );
    });
  }

  /// ---------------- Monthly Tab ----------------
  Widget _buildMonthlyTab(BuildContext context) {
    return Obx(() {
      final monthlyHabits = habitCtrl.habits
          .where((h) => h.frequency == HabitFrequency.monthly)
          .toList();

      final monthlyRecords = habitCtrl.currentRecords.values
          .where(
            (r) =>
                habitCtrl.findHabit(r.habitId)?.frequency ==
                HabitFrequency.monthly,
          )
          .toList();
      final progress = habitCtrl.calculateProgress(monthlyRecords);

      if (monthlyHabits.isEmpty) {
        return const Center(child: Text("No monthly habits yet"));
      }

      return SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              "Solid, You crushed the 7-days Streak.",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text("Keep going!", style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "${(progress * 100).toStringAsFixed(0)}%",
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                               fontWeight: FontWeight.w700,
                              fontSize: 24,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'habit success',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 14
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: SizedBox(
                      width: 140,
                      height: 38,
                      child: DropdownButtonFormField<String>(
                        value: selectedValue3,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                        ),
                        items: options3.map((day) {
                          return DropdownMenuItem(
                            value: day,
                            child: Text(
                              day,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedValue3 = value!;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25,),
            // Line Chart
            SizedBox(
                height: 250,
                width: 400,
                child: LineChart(
                  LineChartData(
                    minY: 0,
                    maxY: 50, //force Y-axis to go up to 50
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        axisNameSize: 20, //increases reserved space for "Habits"
                        axisNameWidget: Text("Habits",
                            style: Theme
                                .of(context)
                                .textTheme
                                .labelLarge),
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 35, // ✅ leaves space for labels
                          interval: 1, // <-- ensure 1 label per habit
                          getTitlesWidget: (value, meta) {
                            final habits = habitCtrl.habits
                                .where((h) =>
                            h.frequency == HabitFrequency.monthly)
                                .toList();

                          if (value.toInt() < 0 ||
                              value.toInt() >= habits.length) {
                            return const SizedBox.shrink();
                          }

                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              habits[value.toInt()].title, // habit title
                              style: const TextStyle(fontSize: 12),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      axisNameSize: 30,
                      axisNameWidget: Text(
                        "Streak",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          // show streak steps in 15s
                          return Text("${(value / 20).toInt()}");
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    for (int i = 0; i < monthlyHabits.length; i++)
                      LineChartBarData(
                        spots: _buildMonthlySpots(habitCtrl),
                        isCurved: true,
                        barWidth: 2,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) {
                            final habitColor = Color(
                              monthlyHabits[index].colorValue!,
                            );
                            final darker = darken(habitColor, 0.34);
                            return FlDotCirclePainter(
                              radius: 5,
                              color: habitColor,
                              strokeWidth: 1.5,
                              strokeColor: habitColor,
                            );
                          },
                        ),
                        color: Colors.blue,
                      ),
                      
                  ]
                  ),
                )
            ),
            const SizedBox(height: 20,),

            Obx(() {
              return HabitListView(
                habits: habitCtrl.monthlyHabits,
                readOnly: true,
              );
            }),
          ],
        ),
      );
    });
  }
}

// Stack(
// alignment: Alignment.center,
// children: [
// CircularProgressIndicator(
// value: progress,
// strokeWidth: 100,
// backgroundColor: Colors.grey.shade200,
// color: Theme
//     .of(context)
//     .colorScheme
//     .primary,
// ),
// Text("${(progress * 100).toStringAsFixed(0)}%",
// style: Theme
//     .of(context)
//     .textTheme
//     .headlineMedium),
// ],
// ),
