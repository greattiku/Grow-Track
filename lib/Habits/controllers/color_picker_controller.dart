import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ColorPickerController extends GetxController {
  /// Predefined colors
  final colors = <Color>[
    Color(0xFFDAD992),
    Color(0xFFEBD6FB),
    Color(0xFF9ED2C6),
    Color(0xFFFCD8CD),
    Color(0xFFCDC1AB),
    Color(0xFFB0DB9C),
  ].obs;

  /// The final selected color
  final selectedColor = Rx<Color?>(Color(0xFFF08787));

  /// Temporary color when picking inside modal
  final tempColor = Rx<Color>(Colors.blue);

  /// Select a color permanently
  void selectColor(Color color) {
    selectedColor.value = color;

    // // Move selected color to the front if not already there
    // if (!colors.contains(color)) {
    //   colors.insert(0, color);
    // } else {
    //   colors.remove(color);
    //   colors.insert(0, color);
    // }
  }

  /// Confirm modal selection
  void confirmSelection() {
    selectColor(tempColor.value);
  }

  /// Cancel modal selection (just discard tempColor)
  void cancelSelection() {
    tempColor.value = selectedColor.value ?? Colors.blue;
  }
}
