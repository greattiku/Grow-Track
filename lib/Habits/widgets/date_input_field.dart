import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smart_habit_tracker/Habits/controllers/habit_controller.dart';

class DateInputField extends StatelessWidget {
  //final String label;
  final Rxn<DateTime> date;
  final HabitController controler;

  const DateInputField({
    super.key,
    //required this.label,
    required this.date,
    required this.controler
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final displayText = date.value != null
          ? DateFormat('dd/MM/yy').format(date.value!)
          : "DD/MM/YY";

      return TextFormField(
        readOnly: true,
        decoration: InputDecoration(
          //hintText: displayText,
          prefixIcon: const Icon(Icons.calendar_month_rounded),
          border: OutlineInputBorder(
          ),
          contentPadding:
          const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        ),
        controller: TextEditingController(text: displayText),
        onTap: () async {
          final now = DateTime.now();
          final picked = await showDatePicker(
            context: context,
            initialDate: date.value ?? now,
            firstDate: DateTime(now.year - 5),
            lastDate: DateTime(now.year + 5),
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
            date.value = picked;
            controler.startDateError.value = null; // <-- clear error immediately
            controler.endDateError.value = null; // <-- clear error immediately
          }
        },
      );
    });
  }
}
