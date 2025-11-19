import '../../../utils/app_imports.dart';

class CreateTaskButton extends StatefulWidget {
  final bool isEdit;
  final VoidCallback? onTap;

  const CreateTaskButton({
    super.key,
    this.isEdit = false,
    this.onTap,
  });

  @override
  State<CreateTaskButton> createState() => _CreateTaskButtonState();
}

class _CreateTaskButtonState extends State<CreateTaskButton> {
  final controller = Get.put(TodoController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: widget.onTap ?? () {},
        child: Container(
          height: 60,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(colors: [
              lightOrange,
              darkOrange,
              darkOrange,
            ]),
          ),
          child: Obx(
            () => controller.loading.value
                ? SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    widget.isEdit ? 'Edit Task' : 'Create Task',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
          ),
        ),
      ),
    );
  }
}
