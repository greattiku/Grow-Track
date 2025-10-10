import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/bottom_nav_controller.dart';

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.index
});

  final IconData icon;
  final String label;
  final int index;

  @override
  Widget build(BuildContext context) {
    final BottomNavController controller =  Get.find<BottomNavController>();
    return Obx(
          () => GestureDetector(
        onTap: () => controller.changePage(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: controller.selectedIndex.value == index
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.onSurface,
              size: 25,

            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: controller.selectedIndex.value == index
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onSurface,
              )
            ),
          ],
        ),
      ),
    );
  }
}
