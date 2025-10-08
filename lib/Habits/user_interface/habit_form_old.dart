// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:smart_habit_tracker/Habits/widgets/color_picker.dart';
// import 'package:smart_habit_tracker/Habits/widgets/frequency_picker.dart';
// import 'package:smart_habit_tracker/Habits/widgets/icon_picker.dart';
// import 'package:smart_habit_tracker/Habits/widgets/reminder_time_picker.dart';
// import 'package:smart_habit_tracker/Widgets/custom_textField.dart';
// import '../../controllers/theme_controller.dart';
// import '../../routes/pages_route.dart';
// import '../../utils/colors.dart';
// import '../controllers/color_picker_controller.dart';
// import '../controllers/habit_controller.dart';
// import '../controllers/icon_picker_controller.dart';
// import '../models/habit_model.dart';
// import '../widgets/date_input_field.dart';
//
// class HabitForm extends StatelessWidget {
//   const HabitForm({super.key, this.habitToEdit});
//
//   final Habit? habitToEdit; // null for create, Habit instance for edit
//
//   // Alternative constructor to get from arguments
//   HabitForm.fromRoute({super.key}) : habitToEdit = Get.arguments?['habitToEdit'];
//
//   @override
//   Widget build(BuildContext context) {
//     final habitCtrl = Get.find<HabitController>();
//     final iconCtrl = Get.find<IconPickerController>();
//     final colorCtrl = Get.find<ColorPickerController>();
//     final theme = Theme.of(context);
//
//     final bool isEditing = habitToEdit != null;
//
//     // Initialize form with existing data if editing - using GetX reactive approach
//     // if (isEditing) {
//     //   WidgetsBinding.instance.addPostFrameCallback((_) {
//     //     habitCtrl.loadHabitForEdit(habitToEdit!);
//     //   });
//     // }
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!isEditing) {
//         // Check if we have arguments with a pre-filled title
//         final args = Get.arguments;
//         if (args != null && args['preFilledTitle'] != null) {
//           final preFilledTitle = args['preFilledTitle'] as String;
//           // Only set if the title field is currently empty
//           if (habitCtrl.titleCtrl.text.isEmpty ||
//               habitCtrl.titleCtrl.text != preFilledTitle) {
//             habitCtrl.titleCtrl.text = preFilledTitle;
//           }
//         }
//       } else {
//         // Existing edit logic
//         habitCtrl.loadHabitForEdit(habitToEdit!);
//       }
//     });
//
//     final themeController = Get.find<ThemeController>();
//     final isDarkMode = themeController.isDarkMode.value;
//     Color activeThumbColor = theme.primaryColorDark;
//     Color activeTrackColor = theme
//         .scaffoldBackgroundColor; // A lighter shade of blue for the track
//     Color inactiveThumbColor = isDarkMode
//         ? AppColors.whiteTextColor
//         : AppColors.borderLight;
//     Color inactiveTrackColor = isDarkMode
//         ? theme.scaffoldBackgroundColor
//         : AppColors.whiteTextColor;
//
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//
//             // Check if we came from habit selection
//             final args = Get.arguments;
//             final fromHabitSelection = args != null && args['fromHabitSelection'] == true;
//
//             if (fromHabitSelection) {
//               // We came from habit selection, go to home
//               Get.offAllNamed(Routes.pages); // or Get.offAllNamed(Routes.pages);
//             } else {
//               // Normal back navigation
//               Get.back();
//             }
//
//             //Get.until((route) => Get.currentRoute == Routes.pages);
//             Get.back();
//           },
//           icon: Icon(Icons.arrow_back),
//         ),
//         title: Text(isEditing ? 'Update Habit' : 'Add New Habit'),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
//         child: ListView(
//           children: [
//             Text(
//               'Habit Title',
//               style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                 color: Theme.of(context).colorScheme.onSecondary,
//               ),
//             ),
//             SizedBox(height: 5),
//             Obx((){
//               return habitCtrl.titleError.value != null
//                   ? Text(
//                 habitCtrl.titleError.value!,
//                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   color: Theme.of(context).colorScheme.error,
//                 ),
//               )
//                   : SizedBox();}
//             ),
//             CustomTextfield(
//               controller: habitCtrl.titleCtrl,
//               hintText: 'Give a title to your habit',
//               onChanged: (value) {
//                 if (habitCtrl.titleError.value != null && value.isNotEmpty) {
//                   habitCtrl.titleError.value = null; // clear error as soon as user types
//                 }
//               },
//             ),
//             const SizedBox(height: 22),
//             Text(
//               'Description',
//               style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                 color: Theme.of(context).colorScheme.onSecondary,
//               ),
//             ),
//             const SizedBox(height: 5),
//             CustomTextfield(
//               controller: habitCtrl.descriptionCtrl,
//               hintText: 'Add more details if you want',
//             ),
//             const SizedBox(height: 10),
//             IconPicker(controller: iconCtrl),
//             SizedBox(height: 30),
//             ColorPickerWidget(controller: colorCtrl),
//             const SizedBox(height: 25),
//             Text(
//               'Frequency',
//               style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                 color: Theme.of(context).colorScheme.onSecondary,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'How often do you want to do this?',
//               style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                 color: Theme.of(context).colorScheme.onSurface,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Obx((){
//               return habitCtrl.frequencyError.value != null
//                   ? Text(
//                 habitCtrl.frequencyError.value!,
//                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   color: Theme.of(context).colorScheme.error,
//                 ),
//               )
//                   : SizedBox();}
//             ),
//             //Frequency Dropdown
//             FrequencyPicker(controller: habitCtrl),
//             const SizedBox(height: 8),
//             Obx((){
//               return SwitchListTile(
//                 trackOutlineColor: WidgetStateProperty.all(
//                   theme.primaryColorDark,
//                 ), // Removes the border
//                 //trackOutlineWidth: WidgetStateProperty.all(0.5),
//                 activeColor: activeThumbColor,
//                 activeTrackColor: activeTrackColor,
//                 inactiveTrackColor: inactiveTrackColor,
//                 inactiveThumbColor: inactiveThumbColor,
//                 //inactiveTrackColor: Theme.of(context).scaffoldBackgroundColor,
//                 contentPadding: EdgeInsets.zero,
//                 title: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Track with a Goal',
//                       style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                         color: Theme.of(context).colorScheme.onSecondary,
//                       ),
//                     ),
//                     Text(
//                       'Track your progress with a measurable target e.g., 8 cups, 30 minutes, 50 reps',
//                       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.onSurface,
//                       ),
//                     ),
//                   ],
//                 ),
//                 value: habitCtrl.trackWithGoal.value,
//                 onChanged: (val){
//                   habitCtrl.trackWithGoal.value = val;
//                   //clear error when toggled off
//                   if (!val) habitCtrl.measurementError.value = null;
//                   if (!val) habitCtrl.targetError.value = null;
//                 },
//                 //onChanged: (val) => habitCtrl.trackWithGoal.value = val,
//               );
//             }),
//
//             // Text(
//             //   'Track with a Goal',
//             //   style: Theme.of(context).textTheme.labelLarge?.copyWith(
//             //     color: Theme.of(context).colorScheme.onSecondary,
//             //   ),
//             // ),
//             const SizedBox(height: 8),
//             Obx((){
//               if (!habitCtrl.trackWithGoal.value) return SizedBox.shrink();
//               return Column(
//                 children: [
//
//                   // Text(
//                   //   '(e.g., 8 cups, 30 minutes, 50 reps)',
//                   //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                   //     color: Theme.of(context).colorScheme.onSurface,
//                   //   ),
//                   // ),
//                   const SizedBox(height: 10),
//                   Text(
//                     'Measurement Unit (What are you measuring?)',
//                     style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                       color: Theme.of(context).colorScheme.onSecondary,
//                     ),
//                   ),
//                   SizedBox(height: 5),
//                   Obx((){
//                     return habitCtrl.measurementError.value != null
//                         ? Text(
//                       habitCtrl.measurementError.value!,
//                       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.error,
//                       ),
//                     )
//                         : SizedBox();
//                   }),
//                   CustomTextfield(
//                     controller: habitCtrl.measurementCtrl,
//                     hintText: 'e.g., cups, minutes, reps',
//                   ),
//                   const SizedBox(height: 30),
//                   Text(
//                     'Target Amount (How much do you want to do?)',
//                     style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                       color: Theme.of(context).colorScheme.onSecondary,
//                     ),
//                   ),
//                   SizedBox(height: 5),
//                   Obx((){
//                     return habitCtrl.targetError.value != null
//                         ? Text(
//                       habitCtrl.targetError.value!,
//                       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.error,
//                       ),
//                     )
//                         : SizedBox();}
//                   ),
//                   CustomTextfield(
//                     controller: habitCtrl.targetCtrl,
//                     hintText: 'e.g., 8, 30, 50',
//                   ),
//                 ],
//               );
//             }),
//             // Text(
//             //   'Track your progress with a measurable target',
//             //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//             //     color: Theme.of(context).colorScheme.onSurface,
//             //   ),
//             // ),
//             // Text(
//             //   '(e.g., 8 cups, 30 minutes, 50 reps)',
//             //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//             //     color: Theme.of(context).colorScheme.onSurface,
//             //   ),
//             // ),
//             // const SizedBox(height: 30),
//             // Text(
//             //   'Measurement Unit (What are you measuring?)',
//             //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//             //     color: Theme.of(context).colorScheme.onSecondary,
//             //   ),
//             // ),
//             // SizedBox(height: 5),
//             // Obx((){
//             //   return habitCtrl.measurementError.value != null
//             //       ? Text(
//             //     habitCtrl.measurementError.value!,
//             //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//             //       color: Theme.of(context).colorScheme.error,
//             //     ),
//             //   )
//             //       : SizedBox();
//             // }),
//             // CustomTextfield(
//             //   controller: habitCtrl.measurementCtrl,
//             //   hintText: 'e.g., cups, minutes, reps',
//             // ),
//             // const SizedBox(height: 30),
//             // Text(
//             //   'Target Amount (How much do you want to do?)',
//             //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//             //     color: Theme.of(context).colorScheme.onSecondary,
//             //   ),
//             // ),
//             // SizedBox(height: 5),
//             // Obx((){
//             //   return habitCtrl.targetError.value != null
//             //       ? Text(
//             //     habitCtrl.targetError.value!,
//             //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//             //       color: Theme.of(context).colorScheme.error,
//             //     ),
//             //   )
//             //       : SizedBox();}
//             // ),
//             // CustomTextfield(
//             //   controller: habitCtrl.targetCtrl,
//             //   hintText: 'e.g., 8, 30, 50',
//             // ),
//             SizedBox(height: 8),
//             Obx((){
//               return SwitchListTile(
//                 trackOutlineColor: WidgetStateProperty.all(
//                   theme.primaryColorDark,
//                 ), // Removes the border
//                 //trackOutlineWidth: WidgetStateProperty.all(0.5),
//                 activeColor: activeThumbColor,
//                 activeTrackColor: activeTrackColor,
//                 inactiveTrackColor: inactiveTrackColor,
//                 inactiveThumbColor: inactiveThumbColor,
//                 contentPadding: EdgeInsets.zero,
//                 title: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Set a Start Day',
//                       style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                         color: Theme.of(context).colorScheme.onSecondary,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       'Set the day your journey begins',
//                       style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                         color: Theme.of(context).colorScheme.onSecondary,
//                       ),
//                     ),
//                   ],
//                 ),
//                 value: habitCtrl.enableStartDate.value,
//                 onChanged: (val) {
//                   habitCtrl.enableStartDate.value = val;
//                   // clear error when toggled off
//                   if (!val) habitCtrl.startDateError.value = null;
//                 },
//               );
//             }),
//             const SizedBox(height: 15),
//             Obx((){
//               if (!habitCtrl.enableStartDate.value) return const SizedBox.shrink();
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Obx((){
//                     return habitCtrl.startDateError.value != null
//                         ? Text(
//                       habitCtrl.startDateError.value!,
//                       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.error,
//                       ),
//                     )
//                         : SizedBox();}
//                   ),
//                   DateInputField(date: habitCtrl.startDate, controler: habitCtrl,),
//
//                 ],
//               );
//             }),
//             const SizedBox(height: 5),
//             Obx((){
//               return SwitchListTile(
//                 trackOutlineColor: WidgetStateProperty.all(
//                   theme.primaryColorDark,
//                 ), // Removes the border
//                 //trackOutlineWidth: WidgetStateProperty.all(0.5),
//                 activeColor: activeThumbColor,
//                 activeTrackColor: activeTrackColor,
//                 inactiveTrackColor: inactiveTrackColor,
//                 inactiveThumbColor: inactiveThumbColor,
//                 contentPadding: EdgeInsets.zero,
//                 title: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Set an End Date',
//                       style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                         color: Theme.of(context).colorScheme.onSecondary,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       'Mark the day you complete this challenge',
//                       style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                         color: Theme.of(context).colorScheme.onSecondary,
//                       ),
//                     ),
//                   ],
//                 ),
//                 value: habitCtrl.enableEndDate.value,
//                 onChanged: (val) {
//                   habitCtrl.enableEndDate.value = val;
//                   if (!val) habitCtrl.endDateError.value = null;
//                 },
//               );
//             }),
//             const SizedBox(height: 15),
//             Obx((){
//               if (!habitCtrl.enableEndDate.value) return const SizedBox.shrink();
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Obx((){
//                     return habitCtrl.endDateError.value != null
//                         ? Text(
//                       habitCtrl.endDateError.value!,
//                       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.error,
//                       ),
//                     )
//                         : SizedBox();}
//                   ),
//                   DateInputField(date: habitCtrl.endDate, controler: habitCtrl,),
//                 ],
//               );
//             }),
//             SizedBox(height: 3),
//             Obx(()=>SwitchListTile(
//               trackOutlineColor: WidgetStateProperty.all(
//                 theme.primaryColorDark,
//               ), // Removes the border
//               //trackOutlineWidth: WidgetStateProperty.all(0.5),
//               activeColor: activeThumbColor,
//               activeTrackColor: activeTrackColor,
//               inactiveTrackColor: inactiveTrackColor,
//               inactiveThumbColor: inactiveThumbColor,
//               contentPadding: EdgeInsets.zero,
//               title: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Reminders',
//                     style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                       color: Theme.of(context).colorScheme.onSecondary,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Reminders help you build steady progress',
//                     style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                       color: Theme.of(context).colorScheme.onSecondary,
//                     ),
//                   ),
//                 ],
//               ),
//               value: habitCtrl.enableReminder.value,
//               onChanged: (val) {
//                 habitCtrl.enableReminder.value = val;
//                 if (!val) {
//                   // clear any selected time if turning off
//                   habitCtrl.pickedDefault.value = null;
//                   habitCtrl.customTime.value = null;
//                   habitCtrl.reminderTimeError.value = null;
//                 }
//               },
//             )),
//             Obx((){
//               if (!habitCtrl.enableReminder.value) return const SizedBox.shrink();
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Obx((){
//                     return habitCtrl.reminderTimeError.value != null
//                         ? Text(
//                       habitCtrl.reminderTimeError.value!,
//                       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.error,
//                       ),
//                     )
//                         : SizedBox();}
//                   ),
//                   ReminderTimePicker(controller: habitCtrl),
//
//                 ],
//               );
//             }),
//
//             // Text(
//             //   'Set a Start Day',
//             //   style: Theme.of(context).textTheme.labelLarge?.copyWith(
//             //     color: Theme.of(context).colorScheme.onSecondary,
//             //   ),
//             // ),
//             // const SizedBox(height: 8),
//             // Text(
//             //   'Set the day your journey begins',
//             //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//             //     color: Theme.of(context).colorScheme.onSecondary,
//             //   ),
//             // ),
//             // const SizedBox(height: 15),
//             // Obx((){
//             //   return habitCtrl.startDateError.value != null
//             //       ? Text(
//             //     habitCtrl.startDateError.value!,
//             //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//             //       color: Theme.of(context).colorScheme.error,
//             //     ),
//             //   )
//             //       : SizedBox();}
//             // ),
//             // DateInputField(date: habitCtrl.startDate),
//             //   const SizedBox(height: 30),
//             //   Text(
//             //     'Set an End Date',
//             //     style: Theme.of(context).textTheme.labelLarge?.copyWith(
//             //       color: Theme.of(context).colorScheme.onSecondary,
//             //     ),
//             //   ),
//             //   const SizedBox(height: 8),
//             //   Text(
//             //     'Mark the day you complete this challenge',
//             //     style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//             //       color: Theme.of(context).colorScheme.onSecondary,
//             //     ),
//             //   ),
//             //   const SizedBox(height: 15),
//             // Obx((){
//             //   return habitCtrl.endDateError.value != null
//             //       ? Text(
//             //     habitCtrl.endDateError.value!,
//             //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//             //       color: Theme.of(context).colorScheme.error,
//             //     ),
//             //   )
//             //       : SizedBox();}
//             // ),
//             //   DateInputField(date: habitCtrl.endDate),
//             //   SizedBox(height: 30),
//             //   Obx((){
//             //     return habitCtrl.reminderTimeError.value != null
//             //         ? Text(
//             //       habitCtrl.reminderTimeError.value!,
//             //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//             //         color: Theme.of(context).colorScheme.error,
//             //       ),
//             //     )
//             //         : SizedBox();}
//             //   ),
//             //   ReminderTimePicker(controller: habitCtrl),
//             const SizedBox(height: 15),
//             Text(
//               'Reminder Message',
//               style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                 color: Theme.of(context).colorScheme.onSecondary,
//               ),
//             ),
//             const SizedBox(height: 5),
//             TextFormField(
//               controller: habitCtrl.reminderMessageCtrl,
//               maxLines: 2,
//               decoration: InputDecoration(
//                   hintText:
//                   'Add a personal nudge, we\'ll send this to motivate you',
//                   enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(20)
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(20)
//                   )
//               ),
//             ),
//             const SizedBox(height: 40),
//             ElevatedButton(
//               onPressed: () async {
//                 // Validate the form first
//                 bool isValid = habitCtrl.validateForm();
//                 if (!isValid) {
//                   // Show a snack bar if form is invalid
//                   Get.snackbar(
//                     'Incomplete Form',
//                     'Please fill in all required fields.',
//                     backgroundColor: Theme.of(context).colorScheme.errorContainer,
//                     colorText: Colors.white,
//                     margin: const EdgeInsets.all(16),
//                     duration: const Duration(seconds: 3),
//                   );
//                   return; // Do not proceed to save
//                 }
//
//                 try {
//                   if (isEditing) {
//                     // Update existing habit
//                     await habitCtrl.updateHabit(habitToEdit!);
//                     Get.snackbar(
//                       'Success',
//                       'Habit updated successfully!',
//                       backgroundColor: Colors.green,
//                       colorText: Colors.white,
//                       margin: const EdgeInsets.all(16),
//                       duration: const Duration(seconds: 2),
//                     );
//                   } else {
//                     // Create new habit
//                     await habitCtrl.createHabit();
//                     Get.snackbar(
//                       'Success:',
//                       'Habit created successfully!',
//                       backgroundColor: Colors.green,
//                       colorText: Colors.white,
//                       margin: const EdgeInsets.all(16),
//                       duration: const Duration(seconds: 2),
//                     );
//                   }
//
//                   // Clear form and navigate back
//                   habitCtrl.clearForm();
//                   print("✅ Closing habit form page...");
//                   // ✅ First, close any open bottom sheet
//                   // if (Navigator.of(context).canPop()) {
//                   //   Navigator.of(context).pop(); // closes bottom sheet if present
//                   // }
//                   //
//                   // // ✅ Then close the HabitForm page
//                   // Get.back();
//
//                   // Check if we came from habit selection
//                   final args = Get.arguments;
//                   final fromHabitSelection = args != null && args['fromHabitSelection'] == true;
//
//                   if (fromHabitSelection) {
//                     // We came from habit selection, go to home
//                     Get.offAllNamed(Routes.pages); // or Get.offAllNamed(Routes.pages);
//                   } else {
//                     // Normal back navigation
//                     Get.until((route) => Get.currentRoute == Routes.pages); // final fallback
//
//                   }
//
//
//                   //Get.until((route) => Get.currentRoute == Routes.pages); // final fallback
//                 } catch (e) {
//                   Get.snackbar(
//                     'Error',
//                     'Failed to ${isEditing ? 'update' : 'create'} habit: $e',
//                     backgroundColor: Colors.red,
//                     colorText: Colors.white,
//                     margin: const EdgeInsets.all(16),
//                     duration: const Duration(seconds: 3),
//                   );
//                 }
//               },
//               style: ElevatedButton.styleFrom(
//                 minimumSize: Size.fromHeight(48),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 padding: const EdgeInsets.symmetric(vertical: 20),
//                 backgroundColor: Theme.of(context).colorScheme.primary,
//               ),
//               child: Center(
//                 child: Text(
//                   isEditing ? 'Update Habit' : 'Save',
//                   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                     color: Theme.of(context).colorScheme.onPrimary,
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
