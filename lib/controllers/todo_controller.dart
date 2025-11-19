// import '../utils/app_imports.dart';
//
// class TodoController extends GetxController {
//   final RxList<TodoItem> todos = <TodoItem>[].obs;
//   final Map<String, Timer> _timers = {};
//   final repo = TodoRepository();
//   final _uuid = const Uuid();
//   final auth = FirebaseAuth.instance;
//   RxBool loading = false.obs;
//
//   final PageController pageController = PageController();
//   final titleController = TextEditingController();
//   final description = TextEditingController();
//
//   RxBool descriptionFocus = false.obs;
//   RxBool labelFocus = false.obs;
//   RxString searchQuery = ''.obs;
//   void setLoading(bool v) => loading.value = v;
//
//   @override
//   void onInit() {
//     super.onInit();
//     debounce(searchQuery, (_) {
//       // no-op here — getter filteredTodos is reactive so UI will update
//     }, time: const Duration(milliseconds: 300));
//     setLoading(true);
//     loadTodos();
//   }
//
//   List<TodoItem> get filteredTodos {
//     final q = searchQuery.value.trim().toLowerCase();
//     if (q.isEmpty) return todos.toList();
//
//     return todos.where((item) {
//       return item.title.toLowerCase().contains(q);
//     }).toList();
//   }
//
//
//   Future<void> loadTodos() async {
//     final items = await repo.getAll();
//     todos.assignAll(items);
//
//     for (var t in todos) {
//       if (t.status == TodoStatus.inProgress && t.startedAt != null) {
//         _startTimerFor(t, resumeFromDb: true);
//       }
//     }
//     setLoading(false);
//   }
//
//   Future<void> addTodo({
//     required String title,
//     required String description,
//     required int durationSeconds,
//   }) async {
//     final id = _uuid.v4();
//     final item = TodoItem(
//       id: id,
//       title: title,
//       description: description,
//       durationSeconds: durationSeconds,
//       remainingSeconds: durationSeconds,
//       status: TodoStatus.todo,
//     );
//
//     await repo.insert(item);
//     todos.insert(0, item);
//   }
//
//   Future<void> updateTodo(TodoItem updated) async {
//     _timers[updated.id]?.cancel();
//     _timers.remove(updated.id);
//
//     if (updated.status == TodoStatus.inProgress) {
//       updated.startedAt = DateTime.now().millisecondsSinceEpoch;
//       _startTimerFor(updated);
//     } else if (updated.status == TodoStatus.paused) {
//       updated.startedAt = null;
//     } else if (updated.status == TodoStatus.done) {
//       updated.remainingSeconds = 0;
//       updated.startedAt = null;
//     }
//
//     await repo.update(updated);
//
//     final index = todos.indexWhere((t) => t.id == updated.id);
//     if (index != -1) {
//       todos[index] = updated;
//       todos.refresh();
//     }
//   }
//
//   Future<void> deleteTodo(String id, String title) async {
//     _timers[id]?.cancel();
//     _timers.remove(id);
//     todos.removeWhere((t) => t.id == id);
//
//     NotificationService.instance.showCompletionNotification(
//       title: 'Todo deleted',
//       body: title,
//     );
//
//     await repo.delete(id);
//   }
//
//   void startTodo(TodoItem item) {
//     if (item.status == TodoStatus.done) return;
//     if (_timers.containsKey(item.id)) return;
//
//     item.status = TodoStatus.inProgress;
//     item.startedAt = DateTime.now().millisecondsSinceEpoch;
//
//     _startTimerFor(item);
//     updateTodo(item);
//   }
//
//   void pauseTodo(TodoItem item) {
//     if (!_timers.containsKey(item.id)) return;
//
//     _timers[item.id]?.cancel();
//     _timers.remove(item.id);
//
//     final elapsed =
//         (DateTime.now().millisecondsSinceEpoch - (item.startedAt ?? 0)) ~/ 1000;
//
//     item.remainingSeconds =
//         (item.remainingSeconds - elapsed).clamp(0, item.durationSeconds);
//
//     item.startedAt = null;
//     item.status = TodoStatus.paused;
//
//     updateTodo(item);
//   }
//
//   void stopTodo(TodoItem item) {
//     _timers[item.id]?.cancel();
//     _timers.remove(item.id);
//
//     item.remainingSeconds = 0;
//     item.startedAt = null;
//     item.status = TodoStatus.done;
//
//     updateTodo(item);
//
//     NotificationService.instance.showCompletionNotification(
//       title: 'Todo completed',
//       body: item.title,
//     );
//   }
//
//   void _startTimerFor(TodoItem item, {bool resumeFromDb = false}) {
//     if (resumeFromDb && item.startedAt != null) {
//       final elapsed =
//           (DateTime.now().millisecondsSinceEpoch - item.startedAt!) ~/ 1000;
//
//       item.remainingSeconds =
//           (item.remainingSeconds - elapsed).clamp(0, item.durationSeconds);
//
//       if (item.remainingSeconds <= 0) {
//         item.remainingSeconds = 0;
//         item.status = TodoStatus.done;
//         item.startedAt = null;
//         updateTodo(item);
//         return;
//       }
//     }
//
//     item.startedAt = DateTime.now().millisecondsSinceEpoch;
//
//     final initialRemaining = item.remainingSeconds;
//     final int startTime = item.startedAt!;
//
//     _timers[item.id] =
//         Timer.periodic(const Duration(seconds: 1), (timer) async {
//       final elapsed =
//           (DateTime.now().millisecondsSinceEpoch - startTime) ~/ 1000;
//
//       final remaining =
//           (initialRemaining - elapsed).clamp(0, item.durationSeconds);
//
//       item.remainingSeconds = remaining;
//
//       if (remaining <= 0) {
//         timer.cancel();
//         _timers.remove(item.id);
//
//         item.remainingSeconds = 0;
//         item.status = TodoStatus.done;
//         item.startedAt = null;
//
//         await repo.update(item);
//         todos.refresh();
//
//         NotificationService.instance.showCompletionNotification(
//           title: 'Todo completed',
//           body: item.title,
//         );
//         return;
//       }
//
//       await repo.update(item);
//       todos.refresh();
//     });
//   }
//
//   String formatTime(int seconds) {
//     final mm = (seconds ~/ 60).toString().padLeft(2, '0');
//     final ss = (seconds % 60).toString().padLeft(2, '0');
//     return '$mm:$ss';
//   }
//
//   void toggleStartPause(TodoItem item) {
//     if (item.status == TodoStatus.inProgress) {
//       pauseTodo(item);
//     } else if (item.status == TodoStatus.todo ||
//         item.status == TodoStatus.paused) {
//       startTodo(item);
//     }
//   }
//
//   void onTaskComplete(
//     int action,
//     int index,
//     TodoItem item,
//     BuildContext context,
//   ) {
//     switch (action) {
//       case 3:
//         Utils.showWarningDialog(
//           context,
//           'Complete Task',
//           'This task will be marked as completed.',
//           'Confirm',
//           () async {
//             _timers[item.id]?.cancel();
//             _timers.remove(item.id);
//
//             item.status = TodoStatus.done;
//             item.remainingSeconds = 0;
//             item.startedAt = null;
//
//             await updateTodo(item);
//
//             NotificationService.instance.showCompletionNotification(
//               title: 'Todo Completed',
//               body: item.title,
//             );
//
//             Get.back();
//           },
//         );
//         break;
//
//       case 2:
//         Utils.showWarningDialog(
//           context,
//           'Delete Task',
//           'Are you sure you want to remove this task?',
//           'Confirm',
//           () async {
//             await deleteTodo(item.id, item.title);
//             Get.back();
//           },
//         );
//         break;
//
//       case 1:
//         showModalBottomSheet(
//           scrollControlDisabledMaxHeightRatio: 0.6,
//           context: context,
//           builder: (_) => TodoFormSheet(editItem: item),
//         );
//         break;
//     }
//   }
//
//   void setDescriptionFocus() {
//     labelFocus.value = false;
//     descriptionFocus.value = true;
//   }
//
//   void onTapOutside() {
//     labelFocus.value = false;
//     descriptionFocus.value = false;
//   }
//
//   void setLabelFocus() {
//     labelFocus.value = true;
//     descriptionFocus.value = false;
//   }
// }


import '../utils/app_imports.dart';

class TodoController extends GetxController {
  final RxList<TodoItem> todos = <TodoItem>[].obs;
  final Map<String, Timer> _timers = {};
  final repo = TodoRepository();
  final _uuid = const Uuid();
  final auth = FirebaseAuth.instance;

  RxBool loading = false.obs;
  RxString searchQuery = ''.obs;

  final PageController pageController = PageController();
  final titleController = TextEditingController();
  final description = TextEditingController();
  RxBool descriptionFocus = false.obs;
  RxBool labelFocus = false.obs;

  void setLoading(bool v) => loading.value = v;

  @override
  void onInit() {
    super.onInit();
    setLoading(true);
    loadTodos();
  }

  List<TodoItem> get filteredTodos {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return todos.toList();
    return todos.where((t) => t.title.toLowerCase().contains(q)).toList();
  }

  Future<void> loadTodos() async {
    try {
      final items = await repo.getAll();
      todos.assignAll(items);
      for (var t in todos) {
        if (t.status == TodoStatus.inProgress && t.startedAt != null) {
          _startTimerFor(t, resumeFromDb: true);
        }
      }
    } finally {
      setLoading(false);
    }
  }

  Future<void> addTodo({
    required String title,
    required String description,
    required int durationSeconds,
  }) async {
    final id = _uuid.v4();
    final item = TodoItem(
      id: id,
      title: title,
      description: description,
      durationSeconds: durationSeconds,
      remainingSeconds: durationSeconds,
      status: TodoStatus.todo,
    );
    await repo.insert(item);
    todos.insert(0, item);
  }

  Future<void> updateTodo(TodoItem updated) async {
    _timers[updated.id]?.cancel();
    _timers.remove(updated.id);

    if (updated.status == TodoStatus.inProgress) {
      updated.startedAt = DateTime.now().millisecondsSinceEpoch;
      _startTimerFor(updated);
    } else if (updated.status == TodoStatus.paused) {
      updated.startedAt = null;
    } else if (updated.status == TodoStatus.done) {
      updated.remainingSeconds = 0;
      updated.startedAt = null;
    }

    await repo.update(updated);

    final index = todos.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      todos[index] = updated;
      todos.refresh();
    }
  }

  Future<void> deleteTodo(String id, String title) async {
    _timers[id]?.cancel();
    _timers.remove(id);
    todos.removeWhere((t) => t.id == id);

    NotificationService.instance.showCompletionNotification(
      title: 'Todo deleted',
      body: title,
    );

    await repo.delete(id);
  }

  void startTodo(TodoItem item) {
    if (item.status == TodoStatus.done) return;
    if (_timers.containsKey(item.id)) return;

    item.status = TodoStatus.inProgress;
    item.startedAt = DateTime.now().millisecondsSinceEpoch;

    _startTimerFor(item);
    updateTodo(item);
  }

  void pauseTodo(TodoItem item) {
    if (!_timers.containsKey(item.id)) return;

    _timers[item.id]?.cancel();
    _timers.remove(item.id);

    final elapsed =
        (DateTime.now().millisecondsSinceEpoch - (item.startedAt ?? 0)) ~/ 1000;

    item.remainingSeconds =
        (item.remainingSeconds - elapsed).clamp(0, item.durationSeconds);

    item.startedAt = null;
    item.status = TodoStatus.paused;

    updateTodo(item);
  }

  void stopTodo(TodoItem item) {
    _timers[item.id]?.cancel();
    _timers.remove(item.id);

    item.remainingSeconds = 0;
    item.startedAt = null;
    item.status = TodoStatus.done;

    updateTodo(item);

    NotificationService.instance.showCompletionNotification(
      title: 'Todo completed',
      body: item.title,
    );
  }

  void _startTimerFor(TodoItem item, {bool resumeFromDb = false}) {
    if (resumeFromDb && item.startedAt != null) {
      final elapsed =
          (DateTime.now().millisecondsSinceEpoch - item.startedAt!) ~/ 1000;
      item.remainingSeconds =
          (item.remainingSeconds - elapsed).clamp(0, item.durationSeconds);
      if (item.remainingSeconds <= 0) {
        item.remainingSeconds = 0;
        item.status = TodoStatus.done;
        item.startedAt = null;
        updateTodo(item);
        return;
      }
    }

    item.startedAt = DateTime.now().millisecondsSinceEpoch;
    final initialRemaining = item.remainingSeconds;
    final int startTime = item.startedAt!;

    _timers[item.id] =
        Timer.periodic(const Duration(seconds: 1), (timer) async {
          final elapsed = (DateTime.now().millisecondsSinceEpoch - startTime) ~/ 1000;
          final remaining = (initialRemaining - elapsed).clamp(0, item.durationSeconds);
          item.remainingSeconds = remaining;

          if (remaining <= 0) {
            timer.cancel();
            _timers.remove(item.id);
            item.remainingSeconds = 0;
            item.status = TodoStatus.done;
            item.startedAt = null;
            await repo.update(item);
            todos.refresh();
            NotificationService.instance.showCompletionNotification(
              title: 'Todo completed',
              body: item.title,
            );
            return;
          }

          await repo.update(item);
          todos.refresh();
        });
  }

  String formatTime(int seconds) {
    final mm = (seconds ~/ 60).toString().padLeft(2, '0');
    final ss = (seconds % 60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  void toggleStartPause(TodoItem item) {
    if (item.status == TodoStatus.inProgress) {
      pauseTodo(item);
    } else if (item.status == TodoStatus.todo || item.status == TodoStatus.paused) {
      startTodo(item);
    }
  }

  void onTaskComplete(int action, int index, TodoItem item, BuildContext context) {
    switch (action) {
      case 3:
        Utils.showWarningDialog(
          context,
          'Complete Task',
          'This task will be marked as completed.',
          'Confirm',
              () async {
            _timers[item.id]?.cancel();
            _timers.remove(item.id);
            item.status = TodoStatus.done;
            item.remainingSeconds = 0;
            item.startedAt = null;
            await updateTodo(item);
            NotificationService.instance.showCompletionNotification(
              title: 'Todo Completed',
              body: item.title,
            );
            Get.back();
          },
        );
        break;
      case 2:
        Utils.showWarningDialog(
          context,
          'Delete Task',
          'Are you sure you want to remove this task?',
          'Confirm',
              () async {
            await deleteTodo(item.id, item.title);
            Get.back();
          },
        );
        break;
      case 1:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => TodoFormSheet(editItem: item),
        );
        break;
    }
  }

  void setDescriptionFocus() {
    labelFocus.value = false;
    descriptionFocus.value = true;
  }

  void onTapOutside() {
    labelFocus.value = false;
    descriptionFocus.value = false;
  }

  void setLabelFocus() {
    labelFocus.value = true;
    descriptionFocus.value = false;
  }
}

