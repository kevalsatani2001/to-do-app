// ignore_for_file: deprecated_member_use

import '../../../utils/app_imports.dart';

class TodoDetailPage extends StatelessWidget {
  final String itemId;

  const TodoDetailPage({required this.itemId, super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TodoController>();

    return Obx(() {
      final exists = controller.todos.any((t) => t.id == itemId);

      if (!exists) {
        Future.microtask(() {
          if (Get.isDialogOpen == true || Get.isBottomSheetOpen == true) {
            Get.back();
          }
          Get.back();
        });
        return const SizedBox.shrink();
      }

      final item = controller.todos.firstWhere((t) => t.id == itemId);

      return Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: darkOrange,
          title: Text(
            item.title,
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 22,
              letterSpacing: 1.3,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.black87),
              onPressed: () => showModalBottomSheet(
                scrollControlDisabledMaxHeightRatio: 0.6,
                context: context,
                builder: (_) => TodoFormSheet(editItem: item),
              ),
            ),
          ],
        ),
        body: Stack(
          children: [
            const BackColors(),
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 120, 20, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopCard(item),
                  const SizedBox(height: 25),
                  _buildTimerCard(item),
                  const SizedBox(height: 25),
                  _buildActionButtons(item, controller, context),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildTopCard(TodoItem item) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.85),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 6),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            item.description,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.orange.withOpacity(.8),
                  Colors.deepOrange.withOpacity(.9),
                ],
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              item.status.name.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerCard(TodoItem item) {
    final controller = Get.find<TodoController>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [
          Text(
            "Remaining Time",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            controller.formatTime(item.remainingSeconds),
            style: const TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.bold,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
      TodoItem item, TodoController controller, BuildContext context) {
    final bool isCompleted = item.status == TodoStatus.done;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (!isCompleted)
          _actionButton(
            icon: item.status == TodoStatus.inProgress
                ? Icons.pause
                : Icons.play_arrow,
            label: item.status == TodoStatus.inProgress ? "Pause" : "Start",
            color: Colors.blueAccent,
            onTap: () => controller.toggleStartPause(item),
          ),
        _actionButton(
          icon: Icons.delete,
          label: "Delete",
          color: Colors.redAccent,
          onTap: () => Utils.showWarningDialog(
            context,
            'Delete Task',
            'Are you sure you want to remove this task?',
            'Confirm',
            () async {
              await controller.deleteTodo(item.id, item.title);
              Get.back();
            },
          ),
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: color.withOpacity(.15),
            border: Border.all(color: color.withOpacity(.4), width: 1.4),
          ),
          child: Column(
            children: [
              Icon(icon, size: 34, color: color),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
