class GameBadge {
  String? id;
  String? title;
  String? description;
  String? iconPath;
  int? requiredStreak; // unlock when streak >= value
  bool unlockedAt;

  GameBadge({
    this.id,
    this.title,
    this.description,
    this.iconPath,
    this.requiredStreak,
    this.unlockedAt = false,
  });

  factory GameBadge.fromJson(Map<String, dynamic> json) => GameBadge(
        id: json['id'] as String?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        iconPath: json['iconPath'] as String?,
        requiredStreak: json['requiredStreak'] as int?,
        unlockedAt: json['unlocked'] == null ? false : json['unlocked'] as bool,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'iconPath': iconPath,
        'requiredStreak': requiredStreak,
        'unlocked': unlockedAt,
      };
}
