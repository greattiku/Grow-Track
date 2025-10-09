import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';



  String getInitials(String fullName) {
    if (fullName.isEmpty) return '';
    final parts = fullName.split(' ');
    String initials = parts[0][0].toUpperCase();
    if (parts.length > 1) initials += parts.last[0].toUpperCase();
    return initials;
  }

Color _applyOpacity(Color color, double opacity) {
  assert(opacity >= 0 && opacity <= 1);
  // convert to 0-255 alpha to avoid precision loss
  return color.withAlpha((opacity * 255).round());
}

String _getDaySuffix(int day) {
  if (day >= 11 && day <= 13) return 'th';
  switch (day % 10) {
    case 1:
      return 'st';
    case 2:
      return 'nd';
    case 3:
      return 'rd';
    default:
      return 'th';
  }
}

String formatDateWithSuffix(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final claimDay = DateTime(date.year, date.month, date.day);

  final difference = today.difference(claimDay).inDays;

  if (difference == 0) {
    return "Today";
  } else if (difference == 1) {
    return "Yesterday";
  } else if (difference > 1 && difference < 7) {
    return "$difference days ago";
  } else {
    final day = date.day;
    final suffix = _getDaySuffix(day);
    final month = DateFormat('MMM').format(date);
    final year = date.year;
    return "$day$suffix $month, $year";
  }
}


// // helper function for day suffix (st, nd, rd, th)
// String _getDaySuffix(int day) {
//   if (day >= 11 && day <= 13) return 'th';
//   switch (day % 10) {
//     case 1:
//       return 'st';
//     case 2:
//       return 'nd';
//     case 3:
//       return 'rd';
//     default:
//       return 'th';
//   }
// }

// String formatDateWithSuffix(DateTime date) {
//   final day = date.day;
//   final suffix = _getDaySuffix(day);
//   final month = DateFormat('MMM').format(date); // e.g., Aug
//   final year = date.year;

//   return "$day$suffix $month, $year";
// }


void showAppSnackBar({
  required String title,
  required String message,
  Color? bgColor,
  double? opacity, // optional 0.0 - 1.0
  Color? textColor,
  IconData? icon,
  SnackPosition position = SnackPosition.TOP,
  int seconds = 3,
}) {
  final baseColor = bgColor ?? Colors.red; // default error color
  final backgroundColor = (opacity == null)
      ? baseColor
      : _applyOpacity(baseColor, opacity);

  Get.snackbar(
    title,
    message,
    backgroundColor: backgroundColor,
    colorText: textColor ?? Colors.white,
    icon: icon != null ? Icon(icon, color: textColor ?? Colors.white) : null,
    snackPosition: position,
    margin: const EdgeInsets.all(12),
    borderRadius: 12,
    duration: Duration(seconds: seconds),
    snackStyle: SnackStyle.FLOATING,
    // elevation: 6,
  );
}
