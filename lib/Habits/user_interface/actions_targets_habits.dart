import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/habit_controller.dart';
import 'habits_list_view.dart';

class HabitsWithGoalPage extends StatelessWidget {
  final habitCtrl = Get.find<HabitController>();

  HabitsWithGoalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Obx(() =>
          HabitListView(habits: habitCtrl.habitsWithGoal)),
    );
  }
}

class HabitsWithoutGoalPage extends StatelessWidget {
  final habitCtrl = Get.find<HabitController>();

  HabitsWithoutGoalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Obx(() =>
          HabitListView(habits: habitCtrl.habitsWithoutGoal)),
    );
  }
}
