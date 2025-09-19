import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/models/habit_preselection.dart';

class HabitPreselectionCard extends StatelessWidget {
  final HabitPreselectionOption habit;
  final VoidCallback onTap;
  final bool isSelected;


  const HabitPreselectionCard({
    super.key,
    required this.habit,
    required this.onTap,
    required this.isSelected, // default not selected
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected? Theme.of(context).colorScheme.primary :habit.backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(habit.imagePath, height: 100, width: 100,),
            const SizedBox(height: 16),
            Text(
              habit.title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: isSelected? Colors.white
                      :Theme.of(context).colorScheme.onSecondary
              ),


            )
          ],
        ),
      ),
    );
  }
}