import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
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

  String selectedValue = "Today";

  final List<String> options = [
    "Today",
    "Yesterday",
    "This Week",
    "Last Week",
    "This Month",
    "Last Month",
  ];
  String selectedValue2 =  "This Week";
  final List<String> options2 = [
    "This Week",
    "Last Week",
  ];

  int _selectedIndex = 0; // 0 = daily, 1 = weekly, 2 = monthly,

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 8),

        //Segmented Control (ToggleButtons)

        Container(
          padding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.onSurface, width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ToggleButtons(
            borderRadius: BorderRadius.circular(12),
            fillColor: Theme.of(context).colorScheme.primary, // selected background
            selectedColor: Colors.white, // selected text
            color: Colors.black54, // unselected text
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
            constraints: const BoxConstraints(
              minHeight: 40,
              minWidth: 120,
            ),
            children: const [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text("Daily", style: TextStyle(fontSize: 16),),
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
              _buildMonthlyTab(context)
            ],
          ),
        ),
      ],
    );
  }

  /// ---------------- Daily Tab ----------------
  Widget _buildDailyTab(BuildContext context) {
    return Obx((){
      final dailyRecords = habitCtrl.currentRecords.values
          .where((r) => habitCtrl.findHabit(r.habitId)?.frequency == HabitFrequency.daily)
          .toList();
      final progress = habitCtrl.calculateProgress(dailyRecords);
      return Column(
        children: [
          const SizedBox(height: 12),
          Text("You're on track 💪",
              style: Theme.of(context).textTheme.bodyLarge),
          Text("Another check keeps the streak alive",
              style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 15,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text("${(progress * 100).toStringAsFixed(0)}%",
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: Theme.of(context).colorScheme.primary)),
                      const SizedBox(width: 10,),
                      Text('habit success', style:
                        Theme.of(context).textTheme.bodyLarge,)
                    ],
                  ),
                  SizedBox(
                    width: 180,
                    height: 40,
                    child: DropdownButtonFormField<String>(
                      initialValue: selectedValue,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey)
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6 ),
                      ),
                      items: options.map((day) {
                        return DropdownMenuItem(
                          value: day,
                          child: Text(day, style: Theme.of(context).textTheme.bodyLarge,),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedValue = value!;
                        });
                      },
                    ),
                  )
                ],
              ),
            ),


          // Circular progress
          SizedBox(
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 100,
                  backgroundColor: Colors.grey.shade200,
                  color: Theme.of(context).colorScheme.primary,
                ),
                Text("${(progress * 100).toStringAsFixed(0)}%",
                    style: Theme.of(context).textTheme.headlineMedium),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Expanded(
            child: Obx(() => HabitListView(
              habits: habitCtrl.dailyHabits,
              readOnly: true,
            )),
          ),
        ],
      );
    });
  }

  /// ---------------- Weekly Tab ----------------
  Widget _buildWeeklyTab(BuildContext context) {
    return Obx((){
      final weeklyRecords = habitCtrl.currentRecords.values
          .where((r) => habitCtrl.findHabit(r.habitId)?.frequency == HabitFrequency.weekly)
          .toList();

      final progress = habitCtrl.calculateProgress(weeklyRecords);
      return Column(
        children: [
          const SizedBox(height: 12),
          Text("Solid, You crushed the 7-days Streak.",
              style: Theme.of(context).textTheme.bodyLarge),
          Text("Keep going!",
              style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text("${(progress * 100).toStringAsFixed(0)}%",
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary)),
                    const SizedBox(width: 10,),
                    Text('habit success', style:
                    Theme.of(context).textTheme.bodyLarge,)
                  ],
                ),
                SizedBox(
                  width: 180,
                  height: 40,
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedValue2,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey)
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6 ),
                    ),
                    items: options2.map((day) {
                      return DropdownMenuItem(
                        value: day,
                        child: Text(day, style: Theme.of(context).textTheme.bodyLarge,),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedValue2 = value!;
                      });
                    },
                  ),
                )
              ],
            ),
          ),

          // Line Chart
          SizedBox(
            height: 200,
            child: LineChart(
                LineChartData(
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (val, _) {
                      switch (val.toInt()) {
                        case 0: return const Text("Drink water");
                        case 1: return const Text("Push Up");
                        case 2: return const Text("Ride Bicycle");
                      }
                      return const Text("");
                    },
                  ),
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  isCurved: true,
                  spots: [
                    FlSpot(0, 80),
                    FlSpot(1, 90),
                    FlSpot(2, 60),
                  ],
                  color: Colors.red,
                ),
                LineChartBarData(
                  isCurved: true,
                  spots: [
                    FlSpot(0, 60),
                    FlSpot(1, 30),
                    FlSpot(2, 100),
                  ],
                  color: Colors.purple,
                ),
              ],
            )
            ),
          ),

          Obx((){
            return Expanded(
              child: HabitListView(
                habits: habitCtrl.weeklyHabits,
                readOnly: true,
              ),
            );
          })
        ],
      );
    });
  }

  /// ---------------- Monthly Tab ----------------
  Widget _buildMonthlyTab(BuildContext context) {
    return Obx((){
      final monthlyRecords = habitCtrl.currentRecords.values
          .where((r) => habitCtrl.findHabit(r.habitId)?.frequency == HabitFrequency.monthly)
          .toList();

      final progress = habitCtrl.calculateProgress(monthlyRecords);
      return Column(
        children: [
          const SizedBox(height: 12),
          Text("Keep the momentum 🔥",
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text("${(progress * 100).toStringAsFixed(0)}% Overall Completion"),

          // Line Chart (same as weekly for now)
          SizedBox(
            height: 200,
            child: LineChart(LineChartData(
              lineBarsData: [
                LineChartBarData(
                  isCurved: true,
                  spots: [
                    FlSpot(0, 50),
                    FlSpot(1, 70),
                    FlSpot(2, 90),
                  ],
                  color: Colors.orange,
                ),
              ],
            )),
          ),

          Expanded(
              child: Obx((){
                return HabitListView(
                  habits: habitCtrl.monthlyHabits,
                  readOnly: true,
                );
              })
          )
        ],
      );
    });
  }
}

