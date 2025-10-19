import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
import 'package:smart_habit_tracker/utils/helper_utility.dart';
import '../../controllers/theme_controller.dart';
import '../controllers/habit_controller.dart';
import '../../routes/pages_route.dart';
import '../models/habit_model.dart';

class HabitListView extends StatelessWidget {
  final List<Habit> habits;
  final bool readOnly;
  final HabitController habitCtrl = Get.find<HabitController>();
  final IconPickerController iconCtrl = Get.find<IconPickerController>();

  HabitListView({super.key, required this.habits, this.readOnly = false});

  Color lighten(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    return hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0)).toColor();
  }

  Color darken(Color c, [double amount = .1]) {
    final hsl = HSLColor.fromColor(c);
    return hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0)).toColor();
  }

  @override
  Widget build(BuildContext context) {
    if (habits.isEmpty) {
      return const Center(child: Text("No habits yet. Add one!"));
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: habits.length,
      itemBuilder: (context, i) {
        final habit = habits[i];
        final record = habitCtrl.currentRecords[habit.id];

        // progress only if goal is defined
        final progress = (habit.targetAmount != null && record != null)
            ? habitCtrl.progressPercent(record, habit.targetAmount!)
            : 0.0;

        final inputCtrl = habitCtrl.getInputController(habit, record);
        final baseColor = Color(habit.colorValue ?? Colors.grey.shade400.toARGB32());
        //final lighter = lighten(baseColor, 0.2);
        //final darker = darken(baseColor, 0.34);
        //final midShade = Color.lerp(lighter, darker, 0.1)!;
        final themeController = Get.find<ThemeController>();
        final isDarkMode = themeController.isDarkMode.value;

        return GestureDetector(
          onTap: (){
            Get.toNamed(Routes.habitLog, arguments: habit);
          },
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
             // margin: EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: applyOpacity(Theme.of(context).colorScheme.onSecondary, 0.08), // shadow color
                    blurRadius: 6, // softness
                    offset: const Offset(2, 4,), // position of shadow
                  ),
                ],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Icon
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: baseColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      IconData(
                        habit.iconCode ?? Icons.flag.codePoint,
                        fontFamily: 'MaterialIcons',
                      ),
                      color: Theme.of(context).scaffoldBackgroundColor,
                    ),
                  ),
                  const SizedBox(width: 12),
            
                  // Right side
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title + edit/delete
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Text(habit.title,
                                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                        overflow: TextOverflow.ellipsis
                                      )),
                                  const SizedBox(width: 5),
                                  // GestureDetector(
                                  //   onTap: () => Get.toNamed(
                                  //     Routes.habitForm,
                                  //     arguments: {'habitToEdit': habit},
                                  //   ),
                                  //   child: const Icon(Icons.edit, size: 17),
                                  // ),
                                  // const SizedBox(width: 10),
                                  // GestureDetector(
                                  //   onTap: () async {
                                  //     await habitCtrl.deleteHabit(habit.id);
                                  //   },
                                  //   child: Icon(
                                  //     Icons.delete,
                                  //     size: 20,
                                  //     color: Theme.of(context).colorScheme.error,
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                            Text(
                              habitCtrl.formatReminderTime(habit.reminderTime!),
                                style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 5,),
            
                        // If goal habit → show progress UI
                        if (habit.targetAmount != null && habit.measurement != null)
                          _buildGoalProgress(
                            context, record, habit, baseColor, inputCtrl, progress, isDarkMode
                          )
                        else
                        // Otherwise → show "without goal" UI
                          _buildNoGoalProgress(
                            context, record, habit, baseColor, progress, isDarkMode
                          ),
            
                        const SizedBox(height: 5),
            
                        // Bottom row
                        Row(
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.trending_up, size: 14),
                                const SizedBox(width: 3,),
                                Text(
                                  "${record?.streakCount ?? 0} "
                                      "${(record?.streakCount ?? 0) == 1 ? 'day' : 'days'}",
                                  style: Theme.of(context).textTheme.bodySmall
                                ),
                              ],
                            ),
                            const SizedBox(width: 30),
                            Row(
                              children: [
                                const Icon(Icons.local_fire_department_outlined, size: 14,),
                                const SizedBox(width: 3,),
                                Text("${record?.points ?? 0} pts",
                                    style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                            const SizedBox(width: 30),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 14,),
                                const SizedBox(width: 3,),
                                Text(
                                  habit.frequency.name[0].toUpperCase() +
                                      habit.frequency.name.substring(1),
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// --- With Goal Progress ---
  Widget _buildGoalProgress(
      BuildContext context,
      record,
      Habit habit,
      Color baseColor,
      TextEditingController inputCtrl,
      double progress,
      bool isDarkMode
      ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "${record?.achievedAmount ?? 0} / ${habit.targetAmount} ${habit.measurement}",
                            style: Theme.of(context).textTheme.bodySmall,
                            // Theme.of(context).textTheme.bodySmall?.copyWith(
                            //   color: Color(0xFF000000)
                            // ),
                          ),
                          // IgnorePointer(
                          //   child: Checkbox(
                          //     activeColor: baseColor,
                          //     side: BorderSide(color: baseColor, width: 1),
                          //     value: (record?.achievedAmount ?? 0) >=
                          //         (habit.targetAmount ?? 0),
                          //     onChanged: (_) {},
                          //     visualDensity: VisualDensity.compact,
                          //   ),
                          // ),
                        ],
                      ),
                      const SizedBox(height: 15,),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: applyOpacity(Color(0XFF242629), 0.2), // shadow color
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
                            builder: (context, value, _) => LinearProgressIndicator(
                              value: value,
                              color: baseColor,
                              backgroundColor: isDarkMode? Color(0XFF303236): Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              minHeight: 10,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: progress * 100),
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      builder: (context, value, _) =>
                          Text("${value.round()}%", style: Theme.of(context).textTheme.bodySmall),
                    ),
                    const SizedBox(width: 4),
                    _circleButton(Icons.remove, () {
                      if (record != null) {
                        habitCtrl.decrementRecord(record, habit.targetAmount!);
                      }
                    }, baseColor, context),
                    const SizedBox(width: 5),
                    readOnly ? SizedBox()
                    :
                    SizedBox(
                      width: 49,
                      height: 24,
                      child: TextField(
                        controller: TextEditingController(
                          text: inputCtrl.text =
                              (record?.achievedAmount ?? 0).toString(),
                        ),
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10, color: baseColor, fontWeight: FontWeight.w900),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide(color: baseColor, width: 2),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide(color: baseColor, width: 2),
                          ),
                        ),
                        onSubmitted: (val) {
                          final parsed = int.tryParse(val) ?? 0;
                          if (record != null) {
                            habitCtrl.setRecordAmount(record, parsed, habit.targetAmount!);
                            if (parsed >= habit.targetAmount!) {
                              Get.snackbar(
                                '🎉 Great job!',
                                'You hit your target for ${habit.title}!',
                                backgroundColor: Colors.green,
                                colorText: Colors.white,
                                margin: const EdgeInsets.all(16),
                                duration: const Duration(seconds: 2),
                              );
                            }
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 5),
                    _circleButton(Icons.add, () {
                      if (record != null) {
                        habitCtrl.incrementRecord(record, habit.targetAmount!);
                        if (record.achievedAmount == habit.targetAmount!) {
                          Get.snackbar(
                            '🌟 Well done!',
                            'You hit your target for ${habit.title}!',
                            backgroundColor: Colors.green,
                            colorText: Colors.white,
                            margin: const EdgeInsets.all(16),
                            duration: const Duration(seconds: 2),
                          );
                        }
                      }
                    }, baseColor, context),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 7,)
          ],
        );
      },
    );
  }

  /// --- Without Goal Progress ---
  Widget _buildNoGoalProgress(
      BuildContext context,
      record,
      Habit habit,
      Color baseColor,
      double progress,
      bool isDarkMode
      ) {

    // Progress should reflect achieved status
    final effectiveProgress = record?.achieved == true ? 1.0 : progress;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 2,),
                  // Title / description
                  Text(
                      (record?.achieved ?? false)?
                      'Completed (1/1)'
                          :'Pending (0/1)',
                      style: Theme
                          .of(context)
                           .textTheme
                           .bodySmall,
                  ),
                  readOnly? const SizedBox(height: 15,)
                  : const SizedBox(height: 5,),
                  // Text(
                  //   habit.description?.isNotEmpty == true
                  //       ? habit.description!
                  //       : habit.title,
                  //   style: Theme
                  //       .of(context)
                  //       .textTheme
                  //       .bodySmall,
                  // ),
                  // Progress bar + Done row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Progress bar (flexible to take available width)
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: applyOpacity(Color(0XFF242629), 0.2), // shadow color
                                blurRadius: 6, // softness
                                offset: const Offset(2, 4,), // position of shadow
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: TweenAnimationBuilder<double>(
                              tween: Tween<double>(begin: 0, end: effectiveProgress),
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                              builder: (context, value, _) => LinearProgressIndicator(
                                value: value,
                                color: baseColor,
                                backgroundColor: isDarkMode? Color(0XFF303236): Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                minHeight: 10,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Done + Checkbox aligned to progress bar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          (record?.achieved ?? false)? Text("Done", style: Theme
                              .of(context)
                              .textTheme
                              .bodySmall) : Text("Not Done", style: Theme
                             .of(context)
                             .textTheme
                             .bodySmall),
                          const SizedBox(width: 15,),
                          readOnly ? SizedBox()
                              :
                          Checkbox(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, // 🔹 shrink touch padding
                            visualDensity: VisualDensity.compact, // 🔹 tighter checkbox
                            activeColor: baseColor,
                            side: BorderSide(color: baseColor, width: 1),
                            value: record?.achieved ?? false,
                            onChanged: (val) {
                              if (record != null) {
                                habitCtrl.toggleDone(record, val ?? false);
                                (record?.achieved ?? false)?
                                Get.snackbar(
                                  '🎉 Great job!',
                                  'You completed ${habit.title}!',
                                  backgroundColor: Colors.green,
                                  colorText: Colors.white,
                                  margin: const EdgeInsets.all(16),
                                  duration: const Duration(seconds: 2),
                                ): SizedBox.shrink();
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
        );
      },
    );
  }



  /// --- Without Goal Progress ---
  // Widget _buildNoGoalProgress(
  //     BuildContext context,
  //     record,
  //     Habit habit,
  //     Color darker,
  //     double progress,
  //     ) {
  //   return LayoutBuilder(
  //     builder: (context, constraints) {
  //       return Row(
  //         crossAxisAlignment: CrossAxisAlignment.end,
  //         children: [
  //           Expanded(
  //             child: Column(
  //               children: [
  //                 Text(
  //                   habit.description?.isNotEmpty == true
  //                       ? habit.description!
  //                       : habit.title,
  //                   style: Theme
  //                       .of(context)
  //                       .textTheme
  //                       .bodySmall,
  //                 ),
  //                 ClipRRect(
  //                   borderRadius: BorderRadius.circular(12),
  //                   child: TweenAnimationBuilder<double>(
  //                     tween: Tween<double>(begin: 0, end: progress),
  //                     duration: const Duration(milliseconds: 300),
  //                     curve: Curves.easeOut,
  //                     builder: (context, value, _) => LinearProgressIndicator(
  //                       value: value,
  //                       color: darker,
  //                       backgroundColor: Colors.white,
  //                       borderRadius: BorderRadius.circular(12),
  //                       minHeight: 10,
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //           const SizedBox(width: 6,),
  //           Row(
  //             mainAxisSize: MainAxisSize.min,
  //             mainAxisAlignment: MainAxisAlignment.end,
  //             children: [
  //               Text("Done", style: Theme
  //                   .of(context)
  //                   .textTheme
  //                   .bodyMedium),
  //               Checkbox(
  //                 activeColor: darker,
  //                 side: BorderSide(color: darker, width: 1),
  //                 value: record?.achieved ?? false,
  //                 onChanged: (val) {
  //                   if (record != null) {
  //                     habitCtrl.toggleDone(record, val ?? false);
  //                   }
  //                 },
  //               ),
  //             ],
  //           ),
  //         ],
  //       );
  //     });
  // }

  Widget _circleButton(IconData icon, VoidCallback onTap, Color color, BuildContext context) {
    return
        readOnly? SizedBox()
            :
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 21,
            height: 21,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: color,
            ),
            child: Icon(icon, size: 18, color: Theme.of(context).scaffoldBackgroundColor),
          ),
        );
  }
}
