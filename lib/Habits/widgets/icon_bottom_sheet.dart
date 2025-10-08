import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
import '../controllers/icon_picker_controller.dart';
import 'icon_option.dart';

class IconBottomSheet extends StatelessWidget {
  final IconPickerController controller;

  const IconBottomSheet({super.key, required this.controller});

  /// Reusable show function
  static void show(BuildContext context, IconPickerController controller) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => IconBottomSheet(controller: controller),
    ).whenComplete(() {
      // Reset search when sheet is closed
      controller.searchQuery.value = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final habitCtrl = Get.find<HabitController>();
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      width: double.infinity,
      child: Column(
        children: [
          const SizedBox(height: 16),
          Container(
            width: 60,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search icons...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => controller.searchQuery.value = value,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(() {
              final icons = controller.filteredIcons;
              return GridView.builder(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 30,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.4,
                ),
                itemCount: icons.length,
                itemBuilder: (_, index) {
                  final icon = icons[index]["icon"] as IconData;
                  return Obx((){
                    final isSelected = controller.tempSelectedIcon.value == icon;
                    return IconOption(
                      icon: icon,
                      isSelected: isSelected,
                      color: controller.getIconColor(icon),
                      onTap: () => controller.tempSelectedIcon.value = icon,
                    );
                  });
                },
              );
            }),
          ),
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(left: 16, right: 16,bottom: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                    onPressed: (){
                      controller.cancelSelection();
                      habitCtrl.isIconTouched.value = true;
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

                // OutlinedButton(
                //   onPressed: () {
                //     controller.cancelSelection();
                //     Get.back();
                //   },
                //   child: const Text("Cancel"),
                // ),
                Obx((){
                  final isEnabled = controller.tempSelectedIcon.value != null;
                    return ElevatedButton(
                      onPressed: isEnabled? () {
                        controller.confirmSelection();

                        Get.back();
                      }: null, // disables the button
                    style: ButtonStyle(
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      ),),
                    padding: WidgetStateProperty.all<EdgeInsets>(
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 35),
                      ),
                    backgroundColor: WidgetStateProperty.resolveWith<Color>(
                      (states) {
                      if (states.contains(WidgetState.disabled)) {
                      return Color(0xFf6888E5); // disabled color
                          }
                      return Theme.of(context).colorScheme.primary; // enabled color
                          },
                      )),
                    child: Center(
                        child: Text('Select',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontWeight: FontWeight.w400,
                          ),
                        )),
                  );}
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}