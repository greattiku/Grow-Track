// class DailyClaim {
//   int? currentDay; // 1–7 within the weekly cycle
//   int? consecutiveDays; // full streak count (does not reset unless user misses a day)
//   DateTime? lastClaimedAt; // last day claimed
//   int? totalPoints; // total cumulative claim points

//   DailyClaim({
//     this.currentDay,
//     this.consecutiveDays,
//     this.lastClaimedAt,
//     this.totalPoints,
//   });

//   DailyClaim copyWith({
//     int? currentDay,
//     int? consecutiveDays,
//     DateTime? lastClaimedAt,
//     int? totalPoints,
//   }) {
//     return DailyClaim(
//       currentDay: currentDay ?? this.currentDay,
//       consecutiveDays: consecutiveDays ?? this.consecutiveDays,
//       lastClaimedAt: lastClaimedAt ?? this.lastClaimedAt,
//       totalPoints: totalPoints ?? this.totalPoints,
//     );
//   }

//   factory DailyClaim.fromJson(Map<String, dynamic> json) => DailyClaim(
//         currentDay: json['currentDay'] as int?,
//         consecutiveDays: json['consecutiveDays'] as int?,
//         lastClaimedAt: json['lastClaimedAt'] != null
//             ? DateTime.parse(json['lastClaimedAt'])
//             : null,
//         totalPoints: json['totalPoints'] as int?,
//       );

//   Map<String, dynamic> toJson() => {
//         'currentDay': currentDay,
//         'consecutiveDays': consecutiveDays,
//         'lastClaimedAt': lastClaimedAt?.toIso8601String(),
//         'totalPoints': totalPoints,
//       };
// }


// lib/Gamification/daily_claim.dart
class DailyClaim {
  int? currentDay; // 1..7 visible in the week UI
  int? consecutiveDays; // full running streak (can exceed 7)
  DateTime? lastClaimedAt; // midnight timestamp of last claim
  int? totalPoints;
  DateTime? firstClaimDate; // date of the first claim in the current visible week cycle

  DailyClaim({
    this.currentDay,
    this.consecutiveDays,
    this.lastClaimedAt,
    this.totalPoints,
    this.firstClaimDate,
  });

  DailyClaim copyWith({
    int? currentDay,
    int? consecutiveDays,
    DateTime? lastClaimedAt,
    int? totalPoints,
    DateTime? firstClaimDate,
  }) {
    return DailyClaim(
      currentDay: currentDay ?? this.currentDay,
      consecutiveDays: consecutiveDays ?? this.consecutiveDays,
      lastClaimedAt: lastClaimedAt ?? this.lastClaimedAt,
      totalPoints: totalPoints ?? this.totalPoints,
      firstClaimDate: firstClaimDate ?? this.firstClaimDate,
    );
  }

  factory DailyClaim.fromJson(Map<String, dynamic> json) => DailyClaim(
        currentDay: json['currentDay'] as int?,
        consecutiveDays: json['consecutiveDays'] as int?,
        lastClaimedAt: json['lastClaimedAt'] != null
            ? DateTime.parse(json['lastClaimedAt'] as String)
            : null,
        totalPoints: json['totalPoints'] as int?,
        firstClaimDate: json['firstClaimDate'] != null
            ? DateTime.parse(json['firstClaimDate'] as String)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'currentDay': currentDay,
        'consecutiveDays': consecutiveDays,
        'lastClaimedAt': lastClaimedAt?.toIso8601String(),
        'totalPoints': totalPoints,
        'firstClaimDate': firstClaimDate?.toIso8601String(),
      };
}