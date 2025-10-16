import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/habit_controller.dart';

class ReminderTimePicker extends StatelessWidget {
  final HabitController controller;

  const ReminderTimePicker({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text('Reminders', style: Theme.of(context).textTheme.labelLarge?.copyWith(
        //     color: Theme.of(context).colorScheme.onSecondary
        // ),),
        // const SizedBox(height: 5,),
        // Text('Reminders help you build steady progress',style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        //     color: Theme.of(context).colorScheme.onSecondary)),const SizedBox(height: 20,),
        Text('Quick Options', style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSecondary
        ),),
        const SizedBox(height: 5),
        Obx(() {
          return Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: controller.defaultOptions.map((time) {
              final isSelected = controller.pickedDefault.value != null &&
                  controller.pickedDefault.value!.hour == time.hour &&
                  controller.pickedDefault.value!.minute == time.minute;

              String label;
              if (time.hour == 6)
                {label = "Morning 6AM";}
              else if (time.hour == 12)
                {label = "Noon 12PM";}
              else
                {label = "Evening 6PM";}

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ElevatedButton(
                      onPressed: (){
                        controller.pickedDefault.value = time;
                        controller.customTime.value = null;
                        //controller.reminderTimeError.value = null;
                      },
                      style: ElevatedButton.styleFrom(
                        //minimumSize: Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: isSelected? Theme.of(context).colorScheme.primary
                            :Theme.of(context).colorScheme.onSurface)
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 2),
                        backgroundColor: isSelected? Theme.of(context).colorScheme.primary: Theme.of(context).scaffoldBackgroundColor,
                        //foregroundColor: isSelected? Colors.white : Theme.of(context).colorScheme.onSecondary
                      ),
                      child: Center(
                          child: Text(label,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isSelected? Colors.white: Theme.of(context).colorScheme.onSecondary,
                              fontWeight: FontWeight.w400,
                            ),
                          ))),
                ),
              );
            }).toList(),
          );
        }),
        const SizedBox(height: 12),
        Text('Custom Time',style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSecondary)),
        const SizedBox(height: 8),
        Obx(() {
          final custom = controller.customTime.value;
          final hourText = custom != null
              ? DateFormat('hh').format(custom)
              : "HH";
          final minText = custom != null
              ? DateFormat('mm').format(custom)
              : "MM";
          final amPm = custom != null ? DateFormat('a').format(custom) : "AM";

          return Row(
            children: [
              // Hour
              _TimeBox(
                text: hourText,
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: custom != null
                        ? TimeOfDay.fromDateTime(custom)
                        : const TimeOfDay(hour: 6, minute: 0),
                      builder: (context, child){
                        return Theme(
                          data: Theme.of(context).copyWith(
                              colorScheme: ColorScheme(
                                  surface: Theme.of(context).scaffoldBackgroundColor,
                                  primary: Theme.of(context).colorScheme.primary,
                                  onError: Theme.of(context).colorScheme.error,
                                  onPrimary: Theme.of(context).colorScheme.onPrimary,
                                  brightness: Theme.of(context).brightness,
                                  secondary: Theme.of(context).secondaryHeaderColor,
                                  error: Theme.of(context).colorScheme.error,
                                  onSecondary: Theme.of(context).colorScheme.onSecondary,
                                  onSurface: Theme.of(context).colorScheme.onSurface
                              )
                          ),
                          child: child!,
                        );
                      }
                  );
                  if (picked != null) {
                    controller.customTime.value = DateTime(
                      0,
                      1,
                      1,
                      picked.hour,
                      picked.minute,
                    );
                    controller.pickedDefault.value = null;
                    //controller.reminderTimeError.value = null;
                  }
                },
              ),
              const SizedBox(width: 5,),
              const Text(" : "),
              const SizedBox(width: 5,),
              // Minute
              _TimeBox(
                text: minText,
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: custom != null
                        ? TimeOfDay.fromDateTime(custom)
                        : const TimeOfDay(hour: 6, minute: 0),
                      builder: (context, child){
                        return Theme(
                          data: Theme.of(context).copyWith(
                              colorScheme: ColorScheme(
                                  surface: Theme.of(context).scaffoldBackgroundColor,
                                  primary: Theme.of(context).colorScheme.primary,
                                  onError: Theme.of(context).colorScheme.error,
                                  onPrimary: Theme.of(context).colorScheme.onPrimary,
                                  brightness: Theme.of(context).brightness,
                                  secondary: Theme.of(context).secondaryHeaderColor,
                                  error: Theme.of(context).colorScheme.error,
                                  onSecondary: Theme.of(context).colorScheme.onSecondary,
                                  onSurface: Theme.of(context).colorScheme.onSurface
                              )
                          ),
                          child: child!,
                        );
                      }
                  );
                  if (picked != null) {
                    controller.customTime.value = DateTime(
                      0,
                      1,
                      1,
                      picked.hour,
                      picked.minute,
                    );
                    controller.pickedDefault.value = null;
                    //controller.reminderTimeError.value = null;
                  }
                },
              ),
              const SizedBox(width: 15),
              // AM/PM toggle
              Container(
                height: 55,
                padding: EdgeInsets.symmetric(horizontal: 3, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: Theme
                      .of(context)
                      .colorScheme
                      .onSurface, width: 1),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white
                ),
                child: ToggleButtons(
                  borderRadius: BorderRadius.circular(12), // Rounded corners
                  fillColor: const Color(0xFF60646C),      // Background color when selected
                  selectedColor: Colors.white,             // Text color when selected
                  color: Theme.of(context).scaffoldBackgroundColor,                     // Text color when not selected
                  borderColor: Colors.white, // Optional: border color
                  isSelected: [amPm == "AM", amPm == "PM"],
                  onPressed: (i) {
                    if (custom != null) {
                      int newHour = custom.hour;
                      if (i == 0) {
                        // AM selected
                        if (custom.hour >= 12) newHour = custom.hour - 12;
                      } else {
                        // PM selected
                        if (custom.hour < 12) newHour = custom.hour + 12;
                      }

                      controller.customTime.value =
                          DateTime(0, 1, 1, newHour, custom.minute);
                      //controller.reminderTimeError.value = null;
                    }
                    controller.pickedDefault.value = null;
                  },
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text("AM"),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text("PM"),
                    ),
                  ],
                ),
              )
            ],
          );
        }),
      ],
    );
  }
}

  class _TimeBox extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _TimeBox({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 51,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.onSurface),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(text, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
