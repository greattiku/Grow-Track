import 'package:flutter/material.dart';
import 'package:get/get.dart';

Color _applyOpacity(Color color, double opacity) {
  assert(opacity >= 0 && opacity <= 1);
  // convert to 0-255 alpha to avoid precision loss
  return color.withAlpha((opacity * 255).round());
}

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
