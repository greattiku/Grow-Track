class Subtask {
  final String id;
  final String parentId;
  final String title;
  bool isDone;

  Subtask({
    required this.id,
    required this.parentId,
    required this.title,
    this.isDone = false,
  });

  factory Subtask.fromJson(Map<String, dynamic> json) => Subtask(
    id: json['id'],
    parentId: json['parentId'],
    title: json['title'],
    isDone: json['isDone'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "parentId": parentId,
    "title": title,
    "isDone": isDone,
  };
}
