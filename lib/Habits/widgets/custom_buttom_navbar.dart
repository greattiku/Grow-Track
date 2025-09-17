import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/bottom_nav_controller.dart';
import 'package:smart_habit_tracker/Habits/widgets/bottom_nav_item.dart';

class CustomBottomNavBar extends StatelessWidget {
  final BottomNavController controller = Get.find<BottomNavController>();

  CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 2.0,
      child: SizedBox(
        height: 150,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              BottomNavItem(icon: Icons.home, label: "Home", index: 0),
              BottomNavItem(icon: Icons.bar_chart, label: "Progress", index: 1),
              SizedBox(width: 40), // space for FAB
              BottomNavItem(icon: Icons.calendar_month_outlined, label: "Habits", index: 2),
              BottomNavItem(icon: Icons.person, label: "Profile", index: 3),
            ],
          ),
        ),
      ),
    );
  }
}