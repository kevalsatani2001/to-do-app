// import '../../../utils/app_imports.dart';
//
// class TaskPageView extends StatelessWidget {
//   TaskPageView({super.key});
//
//   // DO NOT use Get.put here — use the already created controller
//   final controller = Get.find<TodoController>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return TaskList(
//         items: controller.filteredTodos,
//         index: 0,
//       );
//     });
//   }
// }
// ignore_for_file: file_names

import '../../../utils/app_imports.dart';

class TaskPageView extends StatelessWidget {
  const TaskPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return TaskList(index: 0);
  }
}
