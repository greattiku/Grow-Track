import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DateInputField extends StatelessWidget {
  //final String label;
  final Rxn<DateTime> date;

  const DateInputField({
    super.key,
    //required this.label,
    required this.date,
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
          );
          if (picked != null) {
            date.value = picked;
          }
        },
      );
    });
  }
}
