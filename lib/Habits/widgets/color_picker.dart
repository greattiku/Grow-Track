import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/color_picker_controller.dart';
import 'color_picker_modal.dart';

class ColorPickerWidget extends StatelessWidget {
  final ColorPickerController controller = Get.put(ColorPickerController());

  ColorPickerWidget({super.key});

  @override
  Widget build(BuildContext context) {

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
          const Text(
            "Choose a color",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 🔹 First circle = selectedColor
              GestureDetector(
                onTap: () {},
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
              ...controller.colors.map((color) {
                final isSelected = controller.selectedColor.value == color;
                return GestureDetector(
                  onTap: () => controller.selectColor(color),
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
                );
              }),
              // Plus (+) icon
              GestureDetector(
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
            ],
          ),
        ],
      );
    });
  }
}