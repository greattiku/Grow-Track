class Milestone {
  String? id;
  String? title;
  String? description;
  String? iconPath;
  int? requiredPoints;
  bool unlocked; // flag
  DateTime? unlockedTime; // timestamp when it was unlocked
  String? message;

  Milestone({
    this.id,
    this.title,
    this.description,
    this.iconPath,
    this.requiredPoints,
    this.unlocked = false,
    this.unlockedTime,
    this.message,
  });

  factory Milestone.fromJson(Map<String, dynamic> json) => Milestone(
        id: json['id'] as String?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        iconPath: json['iconPath'] as String?,
        requiredPoints: json['requiredPoints'] as int?,
        unlocked: json['unlocked'] == null ? false : json['unlocked'] as bool,
        unlockedTime: json['unlockedTime'] != null
            ? DateTime.tryParse(json['unlockedTime'] as String)
            : null,
        message: json['message'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'iconPath': iconPath,
        'requiredPoints': requiredPoints,
        'unlocked': unlocked,
        'unlockedTime': unlockedTime?.toIso8601String(),
        'message': message,
      };
}

