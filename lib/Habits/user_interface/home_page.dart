import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Gamification/daily_claim_screen.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Habits/controllers/icon_picker_controller.dart';
import 'package:smart_habit_tracker/Habits/widgets/calendar_widget.dart';
import 'package:smart_habit_tracker/Profile/account_profile.dart';
import 'package:smart_habit_tracker/utils/helper_utility.dart';
import 'package:smart_habit_tracker/utils/images.dart';
import '../../controllers/theme_controller.dart';
import '../../routes/pages_route.dart';
import '../controllers/bottom_nav_controller.dart';
import '../controllers/habit_controller.dart';
import '../models/habit_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final habitCtrl = Get.find<HabitController>();

  final iconCtrl = Get.find<IconPickerController>();

  final gameController = Get.find<GameController>();

  //   @override
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      final ctrl = Get.find<GameController>();
      if (!ctrl.hasClaimedToday) {
        Get.to(() => DailyClaimScreen());
      }
    });
  }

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
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Day';
    } else {
      return 'Good Evening';
    }
  }

  String getFirstName(String fullName) {
    if (fullName.isEmpty) return "";
    return fullName.split(" ").first; // take only the first word
  }

  /// Builds the sections for the pie chart.
  List<PieChartSectionData> _buildPieChartSections(List<Habit> habits) {
    if (habits.isEmpty) {
      return [];
    }
    return habits.map((habit) {
      final record = habitCtrl.currentRecords[habit.id];
      final isCompleted = record?.achieved ?? false;
      final color = Color(habit.colorValue ?? Colors.grey.shade400.toARGB32());
      final sectionColor = isCompleted ? color: lighten(color, 0.2);

      return PieChartSectionData(
        color: sectionColor,
        value: 1, // Each habit gets a slice of equal size
        title: '',
        radius: 12,
        showTitle: false,
      );
    }).toList();
  }

  /// Builds the legend for the pie chart.
  Widget _buildLegend(List<Habit> habits) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: habits.map((habit) {
        final baseColor = Color(
          habit.colorValue ?? Colors.grey.shade400.toARGB32(),
        );
        //final darker = darken(baseColor, 0.34);
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(habit.title, style: const TextStyle(fontSize: 11, overflow: TextOverflow.ellipsis))),
              const SizedBox(width: 3,),
            ],
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // final habits = habitCtrl.habits.take(2).toList(); // first 2 only
      final user = Get.find<AuthController>().userDetails.value;
      final habits = habitCtrl.habits.take(3).toList(); // first 2 only
      final records = habits
          .map((h) => habitCtrl.currentRecords[h.id])
          .toList();
      final completedCount = records.where((r) => r?.achieved == true).length;
      final totalHabits = habits.length;
      final themeController = Get.find<ThemeController>();
      final isDarkMode = themeController.isDarkMode.value;
      final totalProgress = totalHabits > 0
          ? completedCount / totalHabits
          : 0.0;
      if (habits.isEmpty) {
        // 👇 Show only greeting + empty state
        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Text(
                '${getGreeting()}, ${user != null ? getFirstName(user.fullName) : ''}!',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: Theme.of(context).primaryColorDark,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 5),
                  const Text('Ready to build your first habit?'),
                  Center(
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
                ],
              ),
            ),
          ],
        );
      }

      return ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 15,
              right: 15,
              top: 10,
              bottom: 5,
            ),
            child: Text(
              '${getGreeting()}, ${user != null ? getFirstName(user.fullName) : ''}!',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Theme.of(context).primaryColorDark,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: [
                SvgPicture.asset(AppImages.fire, height: 16, width: 7),
                Text(
                  '${gameController.bestStreak}-day streak! This is your best yet!',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          CalendarWidget(),
          const SizedBox(height: 12),
          // New row for Habit Insight and Point Balance
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Habit Insight Button
                GestureDetector(
                  onTap: () {
                    final navCtrl = Get.find<BottomNavController>();
                    navCtrl.changePage(1); //switch to ProgressPage index
                  },
                  child: Container(
                    height: 40,
                    width: 130,
                    padding: const EdgeInsets.only(left: 6),
                    decoration: BoxDecoration(
                      color: isDarkMode? Color(0xFF303236)
                      :applyOpacity(Theme.of(
                        context,
                      ).colorScheme.primary, 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      //  mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.bar_chart,
                          color: Theme.of(context).primaryColorDark,
                          size: 14,
                        ),
                        // const SizedBox(width: 3),
                        Text(
                          'Habit Insight',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // Point Balance
                Row(
                  children: [
                    Text(
                      'Point Balance:',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Theme.of(context).colorScheme.onSecondary,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    const SizedBox(width: 2),
                    Row(
                      children: [
                        // Using a text span for the coin icon
                        SvgPicture.asset(
                          AppImages.goldCoin,
                          height: 19,
                          width: 25,
                        ),
                        Text(
                          ' ${gameController.totalPointBalance}',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Pie Chart and Legend
          if (habits.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: _buildLegend(habits)),
                  SizedBox(
                    width: 150,
                    height: 150,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            centerSpaceRadius: 75,
                            sectionsSpace: 20,
                            startDegreeOffset: -90,
                            sections: _buildPieChartSections(habits),
                          ),
                        ),
                        Container(
                          width: 100,
                          height: 100,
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
                              "${(totalProgress * 100).toStringAsFixed(0)}%",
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
                ],
              ),
            ),
          const SizedBox(height: 15),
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
                    navCtrl.changePage(2); //switch to HabitListPage index
                  },
                  child: Text(
                    "See More",
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).primaryColorDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...habits.map((habit) {
            final record = habitCtrl.currentRecords[habit.id];

            final progress = record == null
                ? 0.0
                : habitCtrl.progressPercent(record, habit.targetAmount ?? 0);
            final effectiveProgress = record?.achieved == true ? 1.0 : progress;

            // final inputCtrl = habitCtrl.inputTargetAmountCtrl.putIfAbsent(
            //   habit.id,
            //   () => TextEditingController(
            //     text: (record?.achievedAmount ?? 0).toString(),
            //   ),
            // );

            final baseColor = Color(
              habit.colorValue ?? Colors.grey.shade400.toARGB32(),
            );



            // generate shades
            //final lighter = lighten(baseColor, 0.2);
            //final darker = darken(baseColor, 0.34);
            // final transparent = baseColor.withValues();
            //final midShade = Color.lerp(lighter, darker, 0.1)!;

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: applyOpacity(Theme.of(context).colorScheme.onSecondary, 0.08), // shadow color
                    blurRadius: 6, // softness
                    offset: const Offset(2, 4,), // position of shadow
                  ),
                ],
                border: Border(right: BorderSide(color: baseColor, width: 4)),
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Leading Icon (fills most of the height)
                  Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: baseColor,
                      borderRadius: BorderRadius.circular(8),
                      //border: Border.all(color: Colors.grey)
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
                  // Right side content (title + progress + stats)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title + edit button + delete button + time
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      habit.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge?.copyWith(
                                        overflow: TextOverflow.ellipsis
                                      )
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  // GestureDetector(
                                  //   onTap: () => Get.toNamed(
                                  //     Routes.habitForm,
                                  //     arguments: {'habitToEdit': habit},
                                  //   ),
                                  //   child: Icon(Icons.edit, size: 17),
                                  // ),
                                  // const SizedBox(width: 10),
                                  // GestureDetector(
                                  //   onTap: () async {
                                  //     await habitCtrl.deleteHabit(habit.id);
                                  //   },
                                  //   child: Icon(
                                  //     Icons.delete,
                                  //     size: 20,
                                  //     color: Theme.of(
                                  //       context,
                                  //     ).colorScheme.error,
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                            Text((habit.targetAmount != null && habit.measurement != null)?
                              "${record?.achievedAmount ?? 0} / ${habit.targetAmount ?? 1} ${habit.measurement ?? ''}"
                              : record?.achieved == true? 'Done': 'Not Done',
                              style: Theme.of(context).textTheme.bodySmall

                            ),
                          ],
                        ),
                        //const SizedBox(height: 6),
                        // Progress row
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // Progress text + bar
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    //mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      // Row(
                                      //   children: [
                                      //     Text(
                                      //       "${record?.achievedAmount ?? 0} / ${habit.targetAmount} ${habit.measurement}",
                                      //       style: Theme.of(
                                      //         context,
                                      //       ).textTheme.bodySmall,
                                      //     ),
                                      //     IgnorePointer(
                                      //       child: Checkbox(
                                      //         activeColor:
                                      //             darker, // fill color when checked
                                      //         side: BorderSide(
                                      //           // border color when unchecked
                                      //           color: darker,
                                      //           width: 1,
                                      //         ),
                                      //         value:
                                      //             (record?.achievedAmount ??
                                      //                 0) >=
                                      //             habit.targetAmount,
                                      //         onChanged: (_) {}, // placeholder
                                      //         visualDensity:
                                      //             VisualDensity.compact,
                                      //       ),
                                      //     ),
                                      //   ],
                                      // ),
                                      //const SizedBox(height: 4),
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
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ), // keep rounded edges
                                          child: TweenAnimationBuilder<double>(
                                            tween: Tween<double>(
                                              begin: 0,
                                              end:
                                                  effectiveProgress, // your computed progress value
                                            ),
                                            duration: const Duration(
                                              milliseconds: 300,
                                            ),
                                            curve: Curves.easeOut,
                                            builder: (context, value, _) =>
                                                LinearProgressIndicator(
                                                  value: value,
                                                  color: baseColor,
                                                  backgroundColor: isDarkMode? Color(0XFF303236): Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  minHeight: 10,
                                                ),
                                          ),
                                        ),
                                      ),

                                      // ClipRRect(
                                      //   child: LinearProgressIndicator(
                                      //     value: progress,
                                      //     color: darker,
                                      //     backgroundColor: Colors.white,
                                      //     borderRadius: BorderRadius.circular(12),
                                      //     minHeight: 10,
                                      //   ),
                                      // )
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                TweenAnimationBuilder<double>(
                                  tween: Tween<double>(
                                    begin: 0,
                                    end: effectiveProgress * 100, // percentage
                                  ),
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOut,
                                  builder: (context, value, _) => Text(
                                    "${value.round()}%",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                  ),
                                ),
                                // Text('${(progress * 100).round()}%',
                                //   style: Theme.of(context).textTheme.bodySmall,),
                                // Percentage + buttons (responsive)
                                // Flexible(
                                //   flex: 0,
                                //   child: Row(
                                //     mainAxisSize: MainAxisSize.min,
                                //     crossAxisAlignment: CrossAxisAlignment.end,
                                //     children: [
                                //       TweenAnimationBuilder<double>(
                                //         tween: Tween<double>(
                                //           begin: 0,
                                //           end: progress * 100, // percentage
                                //         ),
                                //         duration: const Duration(
                                //           milliseconds: 300,
                                //         ),
                                //         curve: Curves.easeOut,
                                //         builder: (context, value, _) => Text(
                                //           "${value.round()}%",
                                //           style: Theme.of(
                                //             context,
                                //           ).textTheme.bodyMedium,
                                //         ),
                                //       ),
                                //       // Text('${(progress * 100).round()}%',
                                //       //   style: Theme.of(context).textTheme.bodySmall,),
                                //       const SizedBox(width: 4),
                                //       GestureDetector(
                                //         onTap: record == null
                                //             ? null
                                //             : () => habitCtrl.decrementRecord(
                                //                 record,
                                //                 habit.targetAmount,
                                //               ),
                                //         child: Container(
                                //           width: 21, //fixed width
                                //           height: 21, //fixed height
                                //           //padding: EdgeInsets.all(1),
                                //           decoration: BoxDecoration(
                                //             borderRadius: BorderRadius.circular(
                                //               20,
                                //             ),
                                //             color: darker,
                                //           ),
                                //           child: Icon(
                                //             Icons.remove,
                                //             size: 18,
                                //             color: Colors.white,
                                //           ),
                                //         ),
                                //       ),
                                //       const SizedBox(width: 5),
                                //       SizedBox(
                                //         width: 45,
                                //         height: 22,
                                //         child: TextField(
                                //           decoration: InputDecoration(
                                //             enabledBorder: OutlineInputBorder(
                                //               borderRadius:
                                //                   BorderRadius.circular(6),
                                //               borderSide: BorderSide(
                                //                 color: darker,
                                //               ),
                                //             ),
                                //             focusedBorder: OutlineInputBorder(
                                //               borderRadius:
                                //                   BorderRadius.circular(6),
                                //               borderSide: BorderSide(
                                //                 color: darker,
                                //               ),
                                //             ),
                                //           ),
                                //           textAlign: TextAlign.center,
                                //           //textAlignVertical: TextAlignVertical.center,
                                //           style: Theme.of(
                                //             context,
                                //           ).textTheme.bodySmall,
                                //           controller: //inputCtrl,
                                //           TextEditingController(
                                //             text: inputCtrl.text =
                                //                 (record?.achievedAmount ?? 0)
                                //                     .toString(),
                                //           ),
                                //           keyboardType: TextInputType.number,
                                //           onSubmitted: (val) async {
                                //             final parsed =
                                //                 int.tryParse(val) ?? 0;
                                //             if (record != null) {
                                //               habitCtrl.setRecordAmount(
                                //                 record,
                                //                 parsed,
                                //                 habit.targetAmount,
                                //               );
                                //               //await habitCtrl.finalizeRecord(record, habit.targetAmount);
                                //             }
                                //           },
                                //         ),
                                //       ),
                                //       const SizedBox(width: 5),
                                //       GestureDetector(
                                //         onTap: record == null
                                //             ? null
                                //             : () => habitCtrl.incrementRecord(
                                //                 record,
                                //                 habit.targetAmount,
                                //               ),
                                //         child: Container(
                                //           width: 21, //fixed width
                                //           height: 21, //fixed height
                                //           //padding: EdgeInsets.all(2),
                                //           decoration: BoxDecoration(
                                //             borderRadius: BorderRadius.circular(
                                //               20,
                                //             ),
                                //             color: darker,
                                //           ),
                                //           child: Icon(
                                //             Icons.add,
                                //             size: 18,
                                //             color: Colors.white,
                                //           ),
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 10),

                        // Bottom row starts
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.start,
                        //   children: [
                        //     Row(
                        //       children: [
                        //         Icon(Icons.trending_up, size: 12),
                        //         Text(
                        //           "${record?.streakCount ?? 0} "
                        //           "${(record?.streakCount ?? 0) == 1 ? 'day' : 'days'}",
                        //           style: Theme.of(context).textTheme.bodySmall,
                        //         ),
                        //       ],
                        //     ),
                        //     const SizedBox(width: 30),
                        //     Row(
                        //       children: [
                        //         Icon(Icons.star, size: 12),
                        //         Text(
                        //           "${record?.points ?? 0} pts",
                        //           style: Theme.of(context).textTheme.bodySmall,
                        //         ),
                        //       ],
                        //     ),
                        //     const SizedBox(width: 30),
                        //     Row(
                        //       children: [
                        //         Icon(Icons.calendar_today, size: 12),
                        //         Text(
                        //           habit.frequency.name[0]
                        //               .toUpperCase() +
                        //               habit.frequency.name.substring(1),
                        //           style: Theme.of(context).textTheme.bodySmall,
                        //         ),
                        //       ],
                        //     ),
                        //   ],
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),

          GestureDetector(
            onTap: () => Get.toNamed(Routes.achievement),
            child: Column(
              children: [
                // 🔹 Top Blue Section (Current Achievement)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Obx(() {
                    final gamificationController = Get.find<GameController>();
                    final unlocked = gamificationController.badges
                        .where((b) => b.unlocked)
                        .toList();
                    if (unlocked.isEmpty) {
                      return const CompactAchievementCard(
                        title: "No achievements yet",
                        description: "Start your journey to unlock badges",
                      );
                    }

                    unlocked.sort(
                      (a, b) => b.unlockedTime!.compareTo(a.unlockedTime!),
                    );
                    final latest = unlocked.first;

                    return CompactAchievementCard(
                      iconPath: latest.iconPath,
                      title: latest.title,
                      description: latest.message,
                    );
                  }),
                ),

                // Arrow icon
              ],
            ),
            // ),
          ),
        ],
      );
    });
  }
}
