import '../utils/app_imports.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 0)
enum TodoStatus {
  @HiveField(0)
  todo,
  @HiveField(1)
  inProgress,
  @HiveField(2)
  paused,
  @HiveField(3)
  done,
}

@HiveType(typeId: 1)
class TodoItem {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  int durationSeconds;

  @HiveField(4)
  int remainingSeconds;

  @HiveField(5)
  TodoStatus status;

  @HiveField(6)
  int? startedAt;

  TodoItem({
    required this.id,
    required this.title,
    required this.description,
    required this.durationSeconds,
    required this.remainingSeconds,
    required this.status,
    this.startedAt,
  });

  Map<String, dynamic> toMap() => {
        "id": id,
        "title": title,
        "description": description,
        "durationSeconds": durationSeconds,
        "remainingSeconds": remainingSeconds,
        "status": status.index,
        "startedAt": startedAt,
      };

  factory TodoItem.fromMap(Map<String, dynamic> map) => TodoItem(
        id: map["id"],
        title: map["title"],
        description: map["description"],
        durationSeconds: map["durationSeconds"],
        remainingSeconds: map["remainingSeconds"],
        status: TodoStatus.values[map["status"]],
        startedAt: map["startedAt"],
      );
}
