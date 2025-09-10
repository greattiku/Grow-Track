import 'package:uuid/uuid.dart';

class Habit {
  final String id;
  final String title;
  final String? description;
  final HabitFrequency frequency;
  final DateTime reminderTime;
  final DateTime? endDate;
  final List<int>? weekDays; // For weekly frequency (0 = Sunday, 6 = Saturday)
  final int? monthlyDay; // For monthly frequency
  final int iconCode;
  final int colorValue;
  final List<DateTime> doneDates;

  Habit({
    String? id,
    required this.title,
    this.description,
    required this.frequency,
    required this.reminderTime,
    this.endDate,
    this.weekDays,
    this.monthlyDay,
    this.iconCode = 0xe935, // Default calendar icon
    this.colorValue = 0xFF9E9E9E, // Default grey color
    List<DateTime>? doneDates,
  }) :   id = id?? const Uuid().v4(),
        doneDates = doneDates ?? [];

  /// ✅ Convert Habit to JSON (for API or local storage)
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'frequency': frequency.name,
    'reminderTime': reminderTime.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'weekDays': weekDays,
    'monthlyDay': monthlyDay,
    'iconCode': iconCode,
    'colorValue': colorValue,
    'doneDates': doneDates.map((d) => d.toIso8601String()).toList(),
  };

  /// ✅ Create Habit from JSON
  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    frequency: HabitFrequency.values
        .firstWhere((f) => f.name == json['frequency']),
    reminderTime: DateTime.parse(json['reminderTime']),
    endDate:
    json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
    weekDays: (json['weekDays'] as List?)?.map((e) => e as int).toList(),
    monthlyDay: json['monthlyDay'],
    iconCode: json['iconCode'],
    colorValue: json['colorValue'],
    doneDates: (json['doneDates'] as List?)
        ?.map((e) => DateTime.parse(e))
        .toList() ??
        [],
  );
}

/// Enum for frequency type
enum HabitFrequency {
  daily,
  weekly,
  monthly,
}