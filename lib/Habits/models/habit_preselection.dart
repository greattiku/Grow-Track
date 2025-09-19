import 'package:flutter/material.dart';

import '../../utils/images.dart';

/// Simple model class representing a habit option for selection
class HabitPreselectionOption {
  final String title;
  final String imagePath; // Path to SVG image asset
  final Color backgroundColor;

  const HabitPreselectionOption({
    required this.title,
    required this.imagePath,
    this.backgroundColor = const Color(0xFFEBF3FE)
  });

  @override
  String toString() {
    return 'HabitPreselectionOption(title: $title, imagePath: $imagePath)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HabitPreselectionOption &&
        other.title == title &&
        other.imagePath == imagePath;
  }

  @override
  int get hashCode => title.hashCode ^ imagePath.hashCode;
}

/// Pre-defined habit options for the selection screen
class HabitPreselectionOptions {
  static const List<HabitPreselectionOption> predefined = [
    HabitPreselectionOption(
      title: 'Fitness',
      imagePath: AppImages.fitness
    ),
    HabitPreselectionOption(
      title: 'Meditation',
      imagePath: AppImages.meditation
    ),
    HabitPreselectionOption(
      title: 'Read a Book',
      imagePath: AppImages.book
    ),
    HabitPreselectionOption(
      title: 'Drink Water',
      imagePath: AppImages.water
    ),
    HabitPreselectionOption(
      title: 'Take a walk',
      imagePath: AppImages.walk
    ),
    HabitPreselectionOption(
      title: 'Practice a skill',
      imagePath: AppImages.skill
    ),
  ];

  /// Find a habit option by title
  static HabitPreselectionOption? findByTitle(String title) {
    try {
      return predefined.firstWhere(
            (habit) => habit.title.toLowerCase() == title.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }
}