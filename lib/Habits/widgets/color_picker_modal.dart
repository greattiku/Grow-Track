import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
import 'package:smart_habit_tracker/Habits/user_interface/progress_page.dart';
import '../controllers/color_picker_controller.dart';

class ColorPickerModal extends StatelessWidget {
  const ColorPickerModal({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ColorPickerController>();
    final habitCtrl = Get.find<HabitController>();

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.97,
      width: MediaQuery.of(context).size.width * 0.9,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              "Pick a Color",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSecondary
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(() {
              return ColorPicker(
                  pickerColor: controller.tempColor.value,
                  onColorChanged: (color) => controller.tempColor.value = color,
                  enableAlpha: false, // hide opacity slider
                  labelTypes: const [ColorLabelType.hex], // show HEX only
                  pickerAreaBorderRadius: BorderRadius.circular(18),
                  displayThumbColor: true,
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15, bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                    onPressed: (){
                      controller.cancelSelection();
                      Get.back();
                    },
                    style: ElevatedButton.styleFrom(
                      //minimumSize: Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                          side: BorderSide(color: Theme.of(context).colorScheme.primary)
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 35),
                      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    ),
                    child: Center(
                        child: Text('Cancel',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w400,
                          ),
                        ))),
                ElevatedButton(
                  onPressed: () {
                    controller.confirmSelection();
                    habitCtrl.isColorTouched.value = true;
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    //minimumSize: Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 35),
                    backgroundColor: Theme.of(context).colorScheme.primary,
                  ),
                  child: Center(
                      child: Text('Done',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontWeight: FontWeight.w400,
                        ),
                      )),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}