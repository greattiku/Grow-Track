
// Ensure the PointHistory class is defined
import 'package:flutter/material.dart';

class PointHistory {
  String? weeklyTotal;
  String? title;
  Widget? icon;
  String? total;
  String? subTitlte;
  String? yesterdayPoints;
  String? todayPoints;
  String? bestStreak;
  String? daysLeftForPerfectWeek;
  String? currentStreak;
  String? topHabitTitle;
  String? highestHabitPoint;
  String? runneruUpHabit;
  String? runneruUpHabitPoint;

  PointHistory({
    this.weeklyTotal,
    this.title,
    this.icon,
    this.total,
    this.subTitlte,
    this.yesterdayPoints,
    this.todayPoints,
    this.bestStreak,
    this.daysLeftForPerfectWeek,
    this.currentStreak,
    this.topHabitTitle,
    this.highestHabitPoint,
    this.runneruUpHabit,
    this.runneruUpHabitPoint,
  });
}