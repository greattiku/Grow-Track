import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:smart_habit_tracker/Gamification/daily_claim_screen.dart';
// import 'package:smart_habit_tracker/Gamification/game_controller.dart';
// import '../controllers/habit_controller.dart';
import 'actions_targets_habits.dart';

class HabitsPage extends StatefulWidget {
  const HabitsPage({super.key});

  @override
  State<HabitsPage> createState() => _HabitsPageState();
}

class _HabitsPageState extends State<HabitsPage> {

  int _selectedIndex = 0; // 0 = With Goal, 1 = Without Goal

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
              color: Theme.of(context).colorScheme.secondary, // unselected text
              isSelected: [
                _selectedIndex == 0,
                _selectedIndex == 1,
              ],
              onPressed: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              constraints: const BoxConstraints(
                minHeight: 48,
                minWidth: 150,
              ),
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text("Action Tasks", style: TextStyle(fontSize: 15),),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text("Measured Targets", style: TextStyle(fontSize: 15)),
                ),
              ],
            ),
          ),

        const SizedBox(height: 16),

        //Headings based on selected tab
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _selectedIndex == 0
                  ? "Check these off and stay consistent"
                  : "Work steadily towards your milestones.",
              style: Theme.of(context).textTheme.bodyLarge
            ),
          ),
        ),
        const SizedBox(height: 16),

        //Tab Views replacement
        Expanded(
          child: IndexedStack(
            index: _selectedIndex,
            children: [
              HabitsWithoutGoalPage(),
              HabitsWithGoalPage(),
            ],
          ),
        ),
      ],
    );
  }
}
