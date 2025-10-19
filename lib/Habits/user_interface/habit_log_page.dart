import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/models/habit_log.dart';
import 'package:smart_habit_tracker/utils/helper_utility.dart';
import '../../controllers/theme_controller.dart';
import '../../routes/pages_route.dart';
import '../controllers/habit_controller.dart';
import '../models/habit_model.dart';
//import 'package:intl/intl.dart';


class HabitLogPage extends StatelessWidget {
  final Habit habit;
  final HabitController habitCtrl = Get.find<HabitController>();

  HabitLogPage({super.key, required this.habit});

  Color lighten(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }

  Color darken(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  @override
  Widget build(BuildContext context) {
    // Determine the base color for the habit
    final baseColor = Color(habit.colorValue ?? Colors.grey.shade400.toARGB32());
    final lighter = lighten(baseColor, 0.2);
    //final darker = darken(baseColor, 0.34);
    //final midShade = Color.lerp(lighter, darker, 0.1)!;

    final themeController = Get.find<ThemeController>();
    final isDarkMode = themeController.isDarkMode.value;

    void showDeleteConfirmationDialog(BuildContext context) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            title: const Text('Delete Task'),
            content: const Text(
                'Are you sure you want to delete this habit? This action cannot be undone.'),
            actions: <Widget>[
              TextButton(
                child: const Text('Cancel'),
                onPressed: () {
                  Get.back(); // Close the dialog
                },
              ),
              TextButton(
                child: const Text('Delete'),
                onPressed: () async {
                  await habitCtrl.deleteHabit(habit.id);
                  Get.toNamed(Routes
                      .pages); // Go back to the habits page and remove all routes on top of it.
                },
              ),
            ],
          );
        },
      );
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_outlined, color: Theme.of(context).colorScheme.onSecondary),
          onPressed: () => Get.back(),
        ),
        title: Text(
          habit.title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSecondary
          ),
        ),
        centerTitle: true,
        actions: [
          Theme(
            data: Theme.of(context).copyWith(
              popupMenuTheme: PopupMenuThemeData(
                color: Theme.of(context).scaffoldBackgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            child: PopupMenuButton<String>(
              icon: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: isDarkMode? Color(0XFF303236): Color(0xFFEBF3FE),
                  borderRadius: BorderRadius.circular(20)
                ),
                  child: const Icon(Icons.more_vert,)
              ),
              onSelected: (String result) {
                switch (result) {
                  case 'edit':
                  // Implement navigation to EditHabitPage here
                    Get.toNamed(
                      Routes.habitForm,
                      arguments: {'habitToEdit': habit},
                    );
                    break;
                  case 'duplicate':
                  //habitCtrl.duplicateHabit(habit);
                    break;
                  case 'archive':
                  // This action does nothing for now
                    break;
                  case 'delete':
                    showDeleteConfirmationDialog(context);
                    break;
                }
              },
              itemBuilder: (BuildContext context) =>
              <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'edit',
                  child: Text('Edit Task'),
                ),
                const PopupMenuItem<String>(
                  value: 'duplicate',
                  child: Text('Duplicate Task'),
                ),
                const PopupMenuItem<String>(
                  value: 'archive',
                  child: Text('Archive Task'),
                ),
                const PopupMenuItem<String>(
                  value: 'delete',
                  child: Text('Delete Task'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Wrap the main content in an Obx to make it reactive
              Obx(() {
                // Get the current record for this habit, if it exists
                final record = habitCtrl.currentRecords[habit.id];
                return Column(
                  children: [
                    // Habit Details Card
                    _buildHabitDetailsCard(context, baseColor, lighter, record, isDarkMode),
                    const SizedBox(height: 24),
                    // Log your progress section
                    _buildLogProgressSection(context, baseColor, record, isDarkMode),
                  ],
                );
              }),
              const SizedBox(height: 24),
              // Progress History section
              _buildProgressHistorySection(context, baseColor, lighter),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHabitDetailsCard(BuildContext context, Color cardColor, Color lighterColor,
      record, bool isDarkMode) {
    // Mock data for Best Streak
    //final String bestStreak = "20-Day Streak";

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: cardColor),
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatChip(
                  Icons.trending_up,
                  "${record?.streakCount ?? 0} " "Day Streak"),
              _buildStatChip2(
                  Icons.local_fire_department, "${record?.points ?? 0} pts"),
              _buildStatChip(
                Icons.calendar_today,
                "${habit.frequency.name[0].toUpperCase()}${habit.frequency.name
                    .substring(1)} Task",)
            ],
          ),
          const SizedBox(height: 16),
          // Icon and main text
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 5),
                      decoration: BoxDecoration(
                        color: isDarkMode? applyOpacity(cardColor, 0.2): cardColor,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Icon(
                        IconData(
                          habit.iconCode ?? Icons.flag.codePoint,
                          fontFamily: 'MaterialIcons',
                        ),
                        color: isDarkMode? cardColor : Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 10,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          habit.title,
                          style: Theme
                              .of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(fontWeight: FontWeight.w900,),
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(
                          width: 160,
                          child: Text(
                              habit.description ?? '',
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 2,),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Habit Type:', style: TextStyle( fontSize: 12),),
                  (habit.targetAmount != null && habit.measurement != null)
                      ? Text('Target Goal', style: TextStyle( fontSize: 12),)
                      : Text('Action Task', style: TextStyle(fontSize: 12),)
                ],
              )
            ],
          ),

          const SizedBox(height: 12),

          const SizedBox(height: 16),
          // Reminder and Best Streak
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDetailRow(Icons.access_time, "Reminder Time: ${habitCtrl.formatReminderTime(habit.reminderTime!)}",
                  habitCtrl.formatHabitSchedule(habit)),

              //     habit.frequency.name == 'WEEKLY'? "${habit.weekDays}"
              // : habit.frequency.name == 'MONTHLY' ? "${habit.monthlyDay}"
              // : "${habit.weekDays}"),
                  //habitCtrl.formatReminderTime(habit.reminderTime!)),
              _buildDetailRow2(Icons.wine_bar_sharp, "Best Streak:",
                  "${record?.streakCount ?? 0} " "-Day Streak"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogProgressSection(BuildContext context, Color baseColor,
      record, bool isDarkMode) {
    // Determine which widget to show based on habit type
    if (habit.targetAmount != null && habit.measurement != null) {
      // Goal habit type
      return _buildGoalProgressWidget(context, baseColor, record);
    } else {
      // Action/No-goal habit type
      return _buildNoGoalProgressWidget(context, baseColor, record, isDarkMode);
    }
  }

  Widget _buildGoalProgressWidget(BuildContext context, Color baseColor,
      record) {
    final inputCtrl = habitCtrl.getInputController(habit, record);
    double progress = (record?.achievedAmount ?? 0) / (habit.targetAmount ?? 1);
    progress = progress.clamp(0.0, 1.0); // Ensure progress is between 0 and 1

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            "Log your Progress",
            style: Theme
                .of(context)
                .textTheme
                .titleMedium!
                .copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Column(
            children: [
              // New central widget for goal progress
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _circleButton(Icons.remove, () {
                    if (record != null) {
                      habitCtrl.decrementRecord(record, habit.targetAmount!);
                    }
                  }, baseColor, context),
                  const SizedBox(width: 16),
                  SizedBox(
                    height: 55,
                    width: 100,
                    child: TextField(
                      controller: TextEditingController(
                        text: inputCtrl.text =
                            (record?.achievedAmount ?? 0).toString(),
                      ),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: Theme
                          .of(context)
                          .textTheme
                          .headlineSmall!
                          .copyWith(
                        color: baseColor,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Theme.of(context).scaffoldBackgroundColor,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Color(0xFFD8D9D9), width: 3),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: baseColor, width: 3),
                        ),
                      ),
                      onSubmitted: (val) {
                        final parsed = int.tryParse(val) ?? 0;
                        if (record != null) {
                          habitCtrl.setRecordAmount(
                              record, parsed, habit.targetAmount!);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  _circleButton(Icons.add, () {
                    if (record != null) {
                      habitCtrl.incrementRecord(record, habit.targetAmount!);
                    }
                  }, baseColor, context),
                ],
              ),
              const SizedBox(height: 12),
              // Progress Bar
              Column(
                children: [
                  Text(
                    "${record?.achievedAmount ?? 0} / ${habit.targetAmount ??
                        0} ${habit.measurement ?? ''}",
                    style: Theme
                        .of(context)
                        .textTheme
                        .bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: applyOpacity(Colors.black, 0.2), // shadow color
                                blurRadius: 6, // softness
                                offset: const Offset(2, 4,), // position of shadow
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: TweenAnimationBuilder<double>(
                              tween: Tween<double>(begin: 0, end: progress),
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                              builder: (context, value, _) =>
                                  LinearProgressIndicator(
                                    value: value,
                                    color: baseColor,
                                    backgroundColor: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    minHeight: 18,
                                  ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: progress * 100),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                        builder: (context, value, _) =>
                            Text("${value.round()}%", style: Theme
                                .of(context)
                                .textTheme
                                .bodyLarge),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(progress * 100 == 0? "Ready to Act!": record?.achieved ?? false? "Completed! Great Job"
                      : "Nice Progress", style: Theme
                      .of(context)
                      .textTheme
                      .bodyMedium),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNoGoalProgressWidget(BuildContext context, Color baseColor,
      record, bool isDarkMode) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            "Log your Progress",
            style: Theme
                .of(context)
                .textTheme
                .titleMedium!
                .copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: applyOpacity(Color(0XFF242629), 0.2), // shadow color
                        blurRadius: 6, // softness
                        offset: const Offset(2, 4,), // position of shadow
                      ),
                    ],
                    color: isDarkMode? applyOpacity(baseColor, 0.2): Colors.white,
                    borderRadius: BorderRadius.circular(100)
                ),
                padding: EdgeInsets.all(50),
                child: GestureDetector(
                  onTap: () {
                    if (record != null) {
                      habitCtrl.toggleDone(record, !(record.achieved ?? false));
                    }
                  },
                  child: Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
                      color: record?.achieved ?? false ? baseColor : isDarkMode? applyOpacity(baseColor, 0.2): Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: baseColor,
                        width: 4,
                      ),
                    ),
                    child: Icon(
                      record?.achieved ?? false ? Icons.check : null,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                record?.achieved ?? false
                    ? "Habit is complete for today!"
                    : "Tap to complete for today.",
                style: Theme
                    .of(context)
                    .textTheme
                    .bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProgressHistorySection(BuildContext context, Color baseColor,
      Color lighterColor) {
    return Obx(() {
        final monthlyRecords = habitCtrl.currentRecords.values
            .where((r) =>
        habitCtrl
            .findHabit(r.habitId)
            ?.frequency == HabitFrequency.monthly)
            .toList();

        final dailyRecords = habitCtrl.currentRecords.values
            .where((r) =>
        habitCtrl
            .findHabit(r.habitId)
            ?.frequency == HabitFrequency.daily)
            .toList();

        final weeklyRecords = habitCtrl.currentRecords.values
            .where((r) =>
        habitCtrl
            .findHabit(r.habitId)
            ?.frequency == HabitFrequency.weekly)
            .toList();

      final List<HabitRecord> records;
      final int itemCount;
      final int crossAxisCount;

      switch (habit.frequency) {
        case HabitFrequency.daily:
          records = dailyRecords;
          itemCount = 28; // Show 4 weeks for daily
          crossAxisCount = 7;
          break;
        case HabitFrequency.weekly:
          records = weeklyRecords;
          itemCount = 28; // Show 12 weeks for weekly
          crossAxisCount = 7;
          break;
        case HabitFrequency.monthly:
          records = monthlyRecords;
          itemCount = 28; // Show 12 months for monthly
          crossAxisCount = 7;
          break;
        default:
          records = [];
          itemCount = 0;
          crossAxisCount = 7;
      }

      final progress = habitCtrl.calculateProgress(dailyRecords);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              "Your Progress History",
              style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium!
                  .copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: applyOpacity(Color(0XFF242629), 0.2), // shadow color
                  blurRadius: 6, // softness
                  offset: const Offset(-4, 4), // position of shadow
                ),
              ],
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(15),
              border: Border(right: BorderSide(color: baseColor, width: 4))
              //border: Border.all(color: Theme.of(context).colorScheme.onSurface),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Overall Percentage Completion",
                          style: TextStyle(fontSize: 12,),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text("${(progress * 100).toStringAsFixed(0)}%",
                                style: Theme
                                    .of(context)
                                    .textTheme
                                    .titleLarge!
                                    .copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(width: 4),
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 3, horizontal: 5),
                              decoration: BoxDecoration(
                                color: Color(0xFFB5E9D8),
                                borderRadius: BorderRadius.circular(6)
                              ),
                              child: Row(
                                children: [
                                  Text("2.3%",
                                      style: TextStyle(
                                          fontSize: 10, color: Color(0xFF0B835C))),
                                  const SizedBox(width: 2),
                                  Icon(Icons.arrow_forward, size: 12,color: Color(0xFF0B835C))
                                ],
                              )
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(

                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Theme.of(context).colorScheme.onSurface)
                      ),
                        child: const Icon(Icons.more_horiz)
                    ),
                  ],
                ),
                SizedBox(height: 4,),
                _buildHeatmapWithLabels(context, lighterColor, baseColor, records,
                    itemCount, crossAxisCount),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildHeatmapWithLabels(BuildContext context, Color lighterColor, Color baseColor, List<HabitRecord> records, int itemCount, int crossAxisCount) {
    final List<String> weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Week labels (hidden for now, but good practice to keep the column)
        const Column(
          children: [
            //SizedBox(height: 20), // Align with day labels
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Week 1", style: TextStyle(fontSize: 10,)),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Week 2", style: TextStyle(fontSize: 10,)),
            ),
            SizedBox(height: 5),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Week 3", style: TextStyle(fontSize: 10,)),
            ),
            //SizedBox(height: 5),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Week 4", style: TextStyle(fontSize: 10,)),
            ),
          ],
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeatmapGrid(context, lighterColor, baseColor, records, itemCount, crossAxisCount),
              // Day of week labels
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: weekDays.map((day) => Text(day, style: const TextStyle(fontSize: 10,))).toList(),
              ),

            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeatmapGrid(BuildContext context, Color lighterColor, Color baseColor,
      List<HabitRecord> records, int itemCount, int crossAxisCount) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 1.3,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        double progress = 0;
        final recordIndex = records.length - 1 - index; // Iterate from the end
        if (recordIndex >= 0 && recordIndex < records.length) {
          final record = records[recordIndex];
          if (habit.targetAmount != null && habit.measurement != null) {
            // For goal-based habits
            progress = (record.achievedAmount ?? 0) / (habit.targetAmount!);
          } else {
            // For action-based habits (completed/not completed)
            progress = (record.achieved ?? false) ? 1.0 : 0.0;
          }
          progress = progress.clamp(0.0, 1.0);
        }

        final squareColor = Color.lerp(
            lighterColor, baseColor, progress)!;

        return Container(
          decoration: BoxDecoration(
            color: squareColor,
          ),
        );
      },
    );
  }


  Widget _buildStatChip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16,),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 12, )),
      ],
    );
  }
  Widget _buildStatChip2(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Color(0xFFEC4D1C),),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 28,),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(fontSize: 12,
                    )),
            Text(value,
                style: const TextStyle(fontSize: 11,)),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailRow2(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18,color: Color(0xFFFFA726),),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(fontSize: 12,
                    )),
            Text(value,
                style: const TextStyle(fontSize: 10,)),
          ],
        ),
      ],
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onTap, Color color, BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: color,
        ),
        child: Icon(icon, size: 49, color: Theme.of(context).scaffoldBackgroundColor),
      ),
    );
  }
}