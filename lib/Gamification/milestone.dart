class Milestone {
  String? id;
  String? title;
  String? description;
  String? iconPath;
  int? requiredPoints;
  bool unlockedAt;

  Milestone({
    this.id,
    this.title,
    this.description,
    this.iconPath,
    this.requiredPoints,
    this.unlockedAt = false,
  });

  factory Milestone.fromJson(Map<String, dynamic> json) => Milestone(
        id: json['id'] as String?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        iconPath: json['iconPath'] as String?,
        requiredPoints: json['requiredPoints'] as int?,
        unlockedAt:
            json['unlocked'] == null ? false : json['unlocked'] as bool,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'iconPath': iconPath,
        'requiredPoints': requiredPoints,
        'unlocked': unlockedAt,
      };
}
