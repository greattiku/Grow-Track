import 'dart:convert';

import 'package:smart_habit_tracker/Habits/habit_frquency.dart';
import 'package:smart_habit_tracker/Habits/habit_subtasks.dart';

/// === HABIT ===
class Habit {
  final String id;
  final String title;
  final String description;
  final HabitFrequency frequency;
  final DateTime createdAt;
  final List<Subtask> subtasks;

  Habit({
    required this.id,
    required this.title,
    required this.description,
    required this.frequency,
    required this.createdAt,
    this.subtasks = const [],
  });

  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    frequency: habitFrequencyFromString(json['frequency']),
    createdAt: DateTime.parse(json['createdAt']),
    subtasks:
        (json['subtasks'] as List<dynamic>?)
            ?.map((s) => Subtask.fromJson(s))
            .toList() ??
        [],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "frequency": habitFrequencyToString(frequency),
    "createdAt": createdAt.toIso8601String(),
    "subtasks": subtasks.map((s) => s.toJson()).toList(),
  };
}

/// === PROGRESS CHART DATA ===
