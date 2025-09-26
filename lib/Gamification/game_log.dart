class GameLog {
  String? id;
  DateTime? date;
  String? source;
  int? points;
  String? assetPath;
  int? iconCode;
  String? iconFontFamily;

  GameLog({
    this.id,
    this.date,
    this.source,
    this.points,
    this.assetPath,
    this.iconCode,
    this.iconFontFamily,
  });

  factory GameLog.fromJson(Map<String, dynamic> json) => GameLog(
        id: json['id'] as String?,
        date: json['date'] != null ? DateTime.parse(json['date']) : null,
        source: json['source'] as String?,
        points: json['points'] as int?,
        assetPath: json['assetPath'] as String?,
        iconCode: json['iconCode'] as int?,
        iconFontFamily: json['iconFontFamily'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date?.toIso8601String(),
        'source': source,
        'points': points,
        'assetPath': assetPath,
        'iconCode': iconCode,
        'iconFontFamily': iconFontFamily,
      };
}

// }

// import 'package:flutter/material.dart';
// class GameLog {
//   String? id;
//   DateTime? date;
//   String? source; // "daily_claim", "habit", "achievement"
//   int? points;
//   String? assetPath; // NEW: path to image or SVG

//   GameLog({this.id, this.date, this.source, this.points, this.assetPath});

//   factory GameLog.fromJson(Map<String, dynamic> json) => GameLog(
//         id: json['id'] as String?,
//         date: json['date'] != null ? DateTime.parse(json['date']) : null,
//         source: json['source'] as String?,
//         points: json['points'] as int?,
//         assetPath: json['assetPath'] as String?,
//       );

//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'date': date?.toIso8601String(),
//         'source': source,
//         'points': points,
//         'assetPath': assetPath,
//       };
// }

