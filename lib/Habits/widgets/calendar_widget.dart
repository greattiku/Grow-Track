import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CalendarController extends GetxController {
  late List<DateTime> dates;

  @override
  void onInit() {
    super.onInit();
    _generateDates();
  }

  void _generateDates() {
    // Get today's date
    DateTime today = DateTime.now();
    // Calculate the start date of the 7-day range
    DateTime startDate = today.subtract(const Duration(days: 3));

    // Generate the 7 dates
    dates = List.generate(7, (index) => startDate.add(Duration(days: index)));
  }

  // Helper function to format the date number
  String getDayNumber(DateTime date) {
    return date.day.toString();
  }

  // Helper function to format the day of the week
  String getDayOfWeek(DateTime date) {
    switch (date.weekday) {
      case DateTime.monday:
        return 'Mon';
      case DateTime.tuesday:
        return 'Tue';
      case DateTime.wednesday:
        return 'Wed';
      case DateTime.thursday:
        return 'Thu';
      case DateTime.friday:
        return 'Fri';
      case DateTime.saturday:
        return 'Sat';
      case DateTime.sunday:
        return 'Sun';
      default:
        return '';
    }
  }
}

class CalendarWidget extends StatelessWidget {
  const CalendarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the instance of the controller
    final CalendarController calendarController = Get.find();
    // Get today's date with time stripped for comparison
    DateTime today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(calendarController.dates.length, (index) {
                final date = calendarController.dates[index];
                final bool isToday = date.day == today.day && date.month == today.month && date.year == today.year;
                return Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    margin: const EdgeInsets.symmetric(horizontal: 4.0),
                    decoration: BoxDecoration(
                      color: isToday ? Theme.of(context).colorScheme.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          calendarController.getDayNumber(date),
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: isToday? Colors.white : Theme.of(context).colorScheme.onSecondary
                          )
                        ),
                        const SizedBox(height: 20),
                        Text(
                          calendarController.getDayOfWeek(date),
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: isToday? Colors.white : Theme.of(context).colorScheme.onSecondary
                            )
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          );
  }
}
