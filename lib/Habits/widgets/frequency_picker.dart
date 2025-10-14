import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/habit_controller.dart';
import '../models/habit_model.dart';

class FrequencyPicker extends StatelessWidget {

  const FrequencyPicker({super.key, required this.controller});

  final HabitController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //Frequency dropdown
        Obx(() {
          return DropdownButtonFormField<HabitFrequency>(
              key: ValueKey(controller.frequency.value), // <-- forces recreate on change
            value: controller.frequency.value,
            isExpanded: true,
            dropdownColor: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(10),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Theme.of(context).colorScheme.onSurface),
          ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Theme.of(context).colorScheme.onSurface),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Theme.of(context).colorScheme.onSurface),
              ),
            ),
            icon: const Icon(Icons.arrow_drop_down), // default down arrow
            items: HabitFrequency.values.map((freq) {
              final label = freq.name[0].toUpperCase() + freq.name.substring(1);
              return DropdownMenuItem(
                value: freq,
                child: Text(
                  label,style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface)
                ),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) controller.setFrequency(val);
              controller.isFrequencyTouched.value = true;
              controller.frequencyError.value = null; // <-- clear error immediately
            },
              // onSaved: (val){
              //   if (val != null) controller.setFrequency(val);
              // },
            focusColor: Theme.of(context).colorScheme.onSecondaryContainer // background of dropdown menu
          );
        }),
        const SizedBox(height: 12),

        //Extra UI depending on frequency
        Obx(() {
          if (controller.frequency.value == HabitFrequency.weekly) {
            final weekdays = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text('Select the days you\'ll commit to this habit', style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSecondary
            ),),
                const SizedBox(height: 8,),
                Center(
                  child: Row(
                    children: List.generate(7, (i) {
                      final dayIndex = i + 1; // DateTime weekday: 1=Mon ... 7=Sun
                      return Expanded(
                        child: Obx(() {
                          final selected = controller.selectedWeekly.contains(dayIndex);
                          return Column(
                            children: [
                              Center(
                                child: Text(weekdays[i], style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(context).colorScheme.onSecondary
                                ),),
                              ),
                              Transform.scale(
                                scale: 1.8, // adjust size (default = 1.0)
                                child: Checkbox(
                                  value: selected,
                                  onChanged: (val) {
                                    if (val == true) {
                                      controller.selectedWeekly.add(dayIndex);
                                    } else {
                                      controller.selectedWeekly.remove(dayIndex);
                                    }
                                    controller.frequencyError.value = null; // <-- clear error immediately
                                  },
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(2), //adjust rounded corners
                                  ),
                                  checkColor: Colors.white, //color of the tick
                                  activeColor: Theme.of(context).colorScheme.primary, //fill color when checked
                                  side: BorderSide(
                                    color: Theme.of(context).colorScheme.onSurface, //border color
                                  ),
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  //visualDensity: const VisualDensity(horizontal: -2, vertical: -2),
                                ),
                              ),
                            ],
                          );
                        }),
                      );
                    }),
                  ),
                ),
              ],
            );
          } else if (controller.frequency.value == HabitFrequency.monthly) {
            return Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Choose your monthly date', style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSecondary
                  ),),
                  const SizedBox(height: 6,),
                  Text('Your habit will repeat on this day', style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface)),
                  ListTile(
                    leading: const Icon(Icons.calendar_month_rounded),
                    title: Text(
                      controller.selectedMonthlyDay.value == null
                          ? "Select Date"
                          : "Day ${controller.selectedMonthlyDay.value}",
                    ),
                    //trailing: const Icon(Icons.edit),
                    onTap: () async {
                      final now = DateTime.now();
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: now,
                        firstDate: DateTime(now.year, now.month, 1),
                        lastDate: DateTime(now.year, now.month + 12, 31),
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
                        controller.selectedMonthlyDay.value = picked.day;
                        controller.frequencyError.value = null; // <-- clear error immediately
                      }

                    },
                  ),
                ],
              );
            });
          } else {
            //Daily → nothing extra
            return const SizedBox.shrink();
          }
        }),
      ],
    );
  }
}
