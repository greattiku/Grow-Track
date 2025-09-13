import 'package:uuid/uuid.dart';

class Habit {
  final String id;
  final String title;
  final String? description;
  final HabitFrequency frequency;
  final DateTime reminderTime;
  final String measurement;
  final int targetAmount;
  final String? reminderMessage;
  //final bool completed;
  //final DateTime lastReset;
  //final int progress;
  final DateTime startDate;
  final DateTime? endDate;
  final List<int>? weekDays; // For weekly frequency (0 = Sunday, 6 = Saturday)
  final int? monthlyDay; // For monthly frequency
  final int? iconCode;
  final int? colorValue;
  //final List<DateTime> doneDates;

  Habit({
    String? id,
    required this.title,
    this.description,
    required this.frequency,
    required this.reminderTime,
    required this.measurement,
    required this.targetAmount,
    this.reminderMessage,
    //this.completed = false,
    //DateTime? lastReset,
    //this.progress = 0,
    required this.startDate,
    this.endDate,
    this.weekDays,
    this.monthlyDay,
    this.iconCode,
    this.colorValue,
  }) :  id = id?? const Uuid().v4();
        //lastReset = lastReset ?? DateTime.now();

  //doneDates = doneDates ?? [];

  /// ✅ Convert Habit to JSON (for API or local storage)
  /// Convert Habit to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'frequency': frequency.name, // save enum as string
      'reminderTime': reminderTime.toIso8601String(),
      'measurement': measurement,
      'targetAmount': targetAmount,
      'reminderMessage': reminderMessage,
      //'completed': completed,
      //'lastReset': lastReset.toIso8601String(),
      //'progress': progress,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'weekDays': weekDays,
      'monthlyDay': monthlyDay,
      'iconCode': iconCode,
      'colorValue': colorValue,
    };
  }


  /// ✅ Create Habit from JSON
  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      frequency: HabitFrequency.values.firstWhere(
            (e) => e.name == json['frequency'],
        orElse: () => HabitFrequency.daily,
      ),
      reminderTime: DateTime.parse(json['reminderTime']),
      measurement: json['measurement'],
      targetAmount: json['targetAmount'],
      reminderMessage: json['reminderMessage'],
      //completed: json['completed'] ?? false,
      //lastReset: json['lastReset'] != null
          //? DateTime.parse(json['lastReset'])
          //: null,
      //progress: json['progress'] ?? 0,
      startDate: DateTime.parse(json['startDate']),
      endDate:
      json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      weekDays: (json['weekDays'] as List<dynamic>?)?.map((e) => e as int).toList(),
      monthlyDay: json['monthlyDay'],
      iconCode: json['iconCode'],
      colorValue: json['colorValue'],
    );
  }
  // factory Habit.fromJson(Map<String, dynamic> json) => Habit(
  //   id: json['id'],
  //   title: json['title'],
  //   description: json['description'],
  //   frequency: HabitFrequency.values
  //       .firstWhere((f) => f.name == json['frequency']),
  //   reminderTime: DateTime.parse(json['reminderTime']),
  //   measurement: json['measurement'],
  //   targetAmount: json['targetAmount'],
  //   endDate:
  //   json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
  //   weekDays: (json['weekDays'] as List?)?.map((e) => e as int).toList(),
  //   monthlyDay: json['monthlyDay'],
  //   iconCode: json['iconCode'],
  //   colorValue: json['colorValue'],
  //   doneDates: (json['doneDates'] as List?)
  //       ?.map((e) => DateTime.parse(e))
  //       .toList() ??
  //       [],
  // );
}

/// Enum for frequency type
enum HabitFrequency {
  daily,
  weekly,
  monthly,
}