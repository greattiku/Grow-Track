import 'package:flutter/material.dart';

class RecentActivity {
  final String title;
  final int points;
  final DateTime date;
  final String? assetPath;
  final String source; // "habit" or "gamification"
  final IconData? icon; 

  RecentActivity({
    required this.title,
    required this.points,
    required this.date,
     this.assetPath,
    this.icon,
    required this.source,
  });
}
