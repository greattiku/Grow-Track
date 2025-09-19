class GameBadge {
  String? id;
  String? title;
  String? description;
  String? iconPath;
  int? requiredStreak; // unlock when streak >= value
  bool unlocked; // flag
  DateTime? unlockedTime; // timestamp when it was unlocked

  GameBadge({
    this.id,
    this.title,
    this.description,
    this.iconPath,
    this.requiredStreak,
    this.unlocked = false,
    this.unlockedTime,
  });

  factory GameBadge.fromJson(Map<String, dynamic> json) => GameBadge(
        id: json['id'] as String?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        iconPath: json['iconPath'] as String?,
        requiredStreak: json['requiredStreak'] as int?,
        unlocked: json['unlocked'] == null ? false : json['unlocked'] as bool,
        unlockedTime: json['unlockedTime'] != null
            ? DateTime.tryParse(json['unlockedTime'] as String)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'iconPath': iconPath,
        'requiredStreak': requiredStreak,
        'unlocked': unlocked,
        'unlockedTime': unlockedTime?.toIso8601String(),
      };
}
