import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';
import 'package:smart_habit_tracker/Habits/widgets/icon_bottom_sheet.dart';
import 'package:smart_habit_tracker/Habits/widgets/icon_option.dart';
import '../controllers/icon_picker_controller.dart';

class IconPicker extends StatelessWidget {

 const IconPicker({super.key, required this.controller});

 final IconPickerController controller;

  @override
  Widget build(BuildContext context) {
    final habitCtrl = Get.find<HabitController>();
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
          Text('Pick an icon', style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSecondary
          ),),
          TextButton(onPressed: () => IconBottomSheet.show(context, controller), child: Text("See More", style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Theme.of(context).colorScheme.onSecondary, decoration: TextDecoration.underline),),)
            ],
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: IconOption(

                  icon: controller.selectedIcon.value, isSelected: true, color: controller.getIconColor(controller.selectedIcon.value),
                  size: 40, padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                  onTap: () {
                    controller.selectedIcon.value = controller.selectedIcon.value;
                    habitCtrl.isIconTouched.value = true;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: IconOption(
                  icon: Icons.school, isSelected: controller.selectedIcon.value == Icons.school, color: controller.getIconColor(Icons.school),
                  size: 40, padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                  onTap: () {
                    controller.selectedIcon.value = Icons.school;
                    habitCtrl.isIconTouched.value = true;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: IconOption(
                  icon: Icons.music_note, isSelected: controller.selectedIcon.value == Icons.music_note, color: controller.getIconColor(Icons.music_note),
                  size: 40, padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                  onTap: () {
                    controller.selectedIcon.value = Icons.music_note;
                    habitCtrl.isIconTouched.value = true;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: IconOption(
                  icon: Icons.favorite, isSelected: controller.selectedIcon.value == Icons.favorite, color: controller.getIconColor(Icons.favorite),
                  size: 40, padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                  onTap: () {
                    controller.selectedIcon.value = Icons.favorite;
                    habitCtrl.isIconTouched.value = true;
                  },
                ),
              ),
            ],
          )
        ],
      );
    });
  }

  // Widget _buildIconOption(IconData icon) {
  //   return Obx(() {
  //     final isSelected = controller.selectedIcon.value == icon;
  //     return GestureDetector(
  //       onTap: () => controller.selectedIcon.value = icon,
  //       child: Container(
  //         padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 25),
  //         decoration: BoxDecoration(
  //           border: Border.all(
  //             color: isSelected ? Colors.blue : Colors.grey.shade300,
  //             width: isSelected ? 2 : 1,
  //           ),
  //           borderRadius: BorderRadius.circular(5),
  //         ),
  //         child: Icon(icon, size: 40, color: controller.getIconColor(icon),),
  //       ),
  //     );
  //   });
  // }

  // void _openIconBottomSheet(BuildContext context) {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (_) {
  //       return SizedBox(
  //         height: MediaQuery.of(context).size.height * 0.7,
  //         width: double.infinity,
  //         child: Column(
  //           children: [
  //             const SizedBox(height: 16),
  //             Container(
  //               width: 60,
  //               height: 5,
  //               decoration: BoxDecoration(
  //                 color: Colors.grey[400],
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //             ),
  //             const SizedBox(height: 16),
  //             Padding(
  //               padding: const EdgeInsets.symmetric(horizontal: 30),
  //               child: TextField(
  //                 decoration: const InputDecoration(
  //                   hintText: "Search icons...",
  //                   prefixIcon: Icon(Icons.search),
  //                 ),
  //                 onChanged: (value) =>
  //                 controller.searchQuery.value = value,
  //               ),
  //             ),
  //             const SizedBox(height: 16),
  //             Expanded(
  //               child: Obx(() {
  //                 final icons = controller.filteredIcons;
  //                 return GridView.builder(
  //                   padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
  //                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //                     crossAxisCount: 4,
  //                     crossAxisSpacing: 15,
  //                     mainAxisSpacing: 15,
  //                     childAspectRatio: 1.4
  //                   ),
  //                   itemCount: icons.length,
  //                   itemBuilder: (_, index) {
  //                     final icon = icons[index]["icon"] as IconData;
  //                     return Obx((){
  //                       final isSelected = controller.tempSelectedIcon.value == icon;
  //                       return GestureDetector(
  //                         onTap: () =>
  //                         controller.tempSelectedIcon.value = icon,
  //                         child: Container(
  //                           decoration: BoxDecoration(
  //                             border: Border.all(
  //                               color:
  //                               isSelected ? Colors.blue : Colors.grey.shade300,
  //                               width: isSelected ? 2 : 1,
  //                             ),
  //                             borderRadius: BorderRadius.circular(8),
  //                           ),
  //                           child: Icon(icon, size: 30, color: controller.getIconColor(icon),),
  //                         ),
  //                       );
  //                     });
  //                   },
  //                 );
  //               }),
  //             ),
  //             // cancel/select buttons
  //             Padding(
  //               padding: const EdgeInsets.all(16),
  //               child: Row(
  //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                 children: [
  //                   OutlinedButton(
  //                     onPressed: () {
  //                       controller.cancelSelection();
  //                       Get.back();
  //                     },
  //                     child: const Text("Cancel"),
  //                   ),
  //                   ElevatedButton(
  //                     onPressed: () {
  //                       controller.confirmSelection();
  //                       Get.back();
  //                     },
  //                     child: const Text("Select"),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }
}
