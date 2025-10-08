import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
import 'package:smart_habit_tracker/Habits/user_interface/progress_page.dart';
import '../controllers/color_picker_controller.dart';
import 'color_picker_modal.dart';

class ColorPickerWidget extends StatelessWidget {

  const ColorPickerWidget({super.key, required this.controller});

  final ColorPickerController controller;

  @override
  Widget build(BuildContext context) {
    final habitCtrl = Get.find<HabitController>();
    void openColorPickerModal(BuildContext context) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (_) => const ColorPickerModal(),
      );
    }

    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Choose a color",
              style: Theme.of(context).textTheme.bodyLarge
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //First circle = selectedColor
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    habitCtrl.isColorTouched.value = true;
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: controller.selectedColor.value,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.blue, width: 2),
                    ),
                  ),
                ),
              ),
              ...controller.colors.map((color) {
                final isSelected = controller.selectedColor.value == color;
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      controller.selectColor(color);
                      habitCtrl.isColorTouched.value = true;
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? Colors.blue : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                );
              }),
              // Plus (+) icon
              Expanded(
                child: GestureDetector(
                  onTap: () => openColorPickerModal(context),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.blue, width: 2),
                    ),
                    child: Icon(Icons.add, color: Colors.blue),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}