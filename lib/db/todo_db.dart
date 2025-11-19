import '../utils/app_imports.dart';

class TodoHive {
  static const boxName = "todos";

  static Future<void> init() async {
    Hive.registerAdapter(TodoStatusAdapter());
    Hive.registerAdapter(TodoItemAdapter());
    await Hive.openBox<TodoItem>(boxName);
  }

  static Box<TodoItem> get box => Hive.box<TodoItem>(boxName);
}
