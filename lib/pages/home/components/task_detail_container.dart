// ignore_for_file: deprecated_member_use

import '../../../utils/app_imports.dart';

class TaskDetailContainer extends StatelessWidget {
  final int index;
  final int ind;
  final TodoItem item;

  TaskDetailContainer({
    super.key,
    required this.index,
    required this.ind,
    required this.item,
  });

  final controller = Get.find<TodoController>();

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(item.id),
      confirmDismiss: (direction) async {
        return await Utils.showWarningDialog(
          context,
          'Remove Task',
          'Are you sure to remove this task?',
          'Confirm',
              () {
            controller.deleteTodo(item.id, item.title);
          },
        );
      },
      child: InkWell(
        onTap: () => Get.to(() => TodoDetailPage(itemId: item.id)),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: lightAccentBlue.withOpacity(.5),
                offset: Offset(0, 5),
                blurRadius: 10,
              ),
            ],
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              // If TaskTitle expects index-based logic, update it to accept item as well.
              TaskTitle(index: index, ind: ind),

              const Spacer(flex: 2),

              item.status == TodoStatus.done
                  ? Container(
                height: 30,
                width: 30,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [lightOrange, darkOrange],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: lightOrange,
                      offset: Offset(0, 10),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: const Icon(Icons.done, color: Colors.white),
              )
                  : Padding(
                padding: const EdgeInsets.only(top: 20),
                child: PopupMenuButton(
                  onSelected: (value) =>
                      controller.onTaskComplete(value, index, item, context),
                  surfaceTintColor: Colors.white,
                  padding: EdgeInsets.zero,
                  icon: const Icon(Icons.more_vert_rounded,
                      color: Colors.grey, size: 24),
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  itemBuilder: (context) {
                    return const [
                      PopupMenuItem(
                        value: 1,
                        height: 25,
                        child: Row(
                          children: [
                            Icon(Icons.edit_note, color: Colors.orange, size: 14),
                            SizedBox(width: defaultPadding / 2),
                            Text('Edit'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 2,
                        height: 25,
                        child: Row(
                          children: [
                            Icon(Icons.delete_outline,
                                color: Colors.orange, size: 14),
                            SizedBox(width: defaultPadding / 2),
                            Text('Delete'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 3,
                        height: 25,
                        child: Row(
                          children: [
                            Icon(Icons.done_all_outlined, color: Colors.orange, size: 14),
                            SizedBox(width: defaultPadding / 2),
                            Text('Complete'),
                          ],
                        ),
                      ),
                    ];
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
