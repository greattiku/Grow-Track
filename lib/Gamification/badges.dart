class Badge {
  final String id;
  final String title;
  final String description;
  final DateTime unlockedAt;

  Badge({
    required this.id,
    required this.title,
    required this.description,
    required this.unlockedAt,
  });

  factory Badge.fromJson(Map<String, dynamic> json) => Badge(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    unlockedAt: DateTime.parse(json['unlockedAt']),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "unlockedAt": unlockedAt.toIso8601String(),
  };
}
