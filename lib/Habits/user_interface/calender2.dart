// import 'package:flutter/material.dart';
//
// class CalendarController extends GetxController {
//   late List<DateTime> dates;
//
//   @override
//   void onInit() {
//     super.onInit();
//     _generateDates();
//   }
//
//   void _generateDates() {
//     // Get today's date
//     DateTime today = DateTime.now();
//     // Calculate the start date of the 7-day range
//     DateTime startDate = today.subtract(const Duration(days: 3));
//
//     // Generate the 7 dates
//     dates = List.generate(7, (index) => startDate.add(Duration(days: index)));
//   }
//
//   // Helper function to format the date number
//   String getDayNumber(DateTime date) {
//     return date.day.toString();
//   }
//
//   // Helper function to format the day of the week
//   String getDayOfWeek(DateTime date) {
//     switch (date.weekday) {
//       case DateTime.monday:
//         return 'Mon';
//       case DateTime.tuesday:
//         return 'Tue';
//       case DateTime.wednesday:
//         return 'Wed';
//       case DateTime.thursday:
//         return 'Thu';
//       case DateTime.friday:
//         return 'Fri';
//       case DateTime.saturday:
//         return 'Sat';
//       case DateTime.sunday:
//         return 'Sun';
//       default:
//         return '';
//     }
//   }
// }
//
// class CalendarPage extends StatelessWidget {
//   const CalendarPage({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     // Get the instance of the controller
//     final CalendarController calendarController = Get.find();
//     // Get today's date with time stripped for comparison
//     DateTime today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.05),
//                 blurRadius: 10,
//                 offset: const Offset(0, 5),
//               ),
//             ],
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: List.generate(calendarController.dates.length, (index) {
//               final date = calendarController.dates[index];
//               final bool isToday = date.day == today.day && date.month == today.month && date.year == today.year;
//               return Expanded(
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 12.0),
//                   margin: const EdgeInsets.symmetric(horizontal: 4.0),
//                   decoration: BoxDecoration(
//                     color: isToday ? Colors.blue : Colors.transparent,
//                     borderRadius: BorderRadius.circular(50),
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         calendarController.getDayNumber(date),
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: isToday ? Colors.white : Colors.black87,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         calendarController.getDayOfWeek(date),
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                           color: isToday ? Colors.white : Colors.black54,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }),
//           ),
//         ),
//       ),
//     );
//   }
// }
