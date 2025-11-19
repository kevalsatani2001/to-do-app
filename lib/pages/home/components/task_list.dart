import '../../../utils/app_imports.dart';

class TaskList extends StatelessWidget {
  final int index;

  const TaskList({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Responsive(
      tablet: Grid(crossAsis: 2, ratio: 3, ind: index),
      largeTablet: Grid(crossAsis: 3, ratio: 3, ind: index),
      mobile: Grid(crossAsis: 1, ratio: 3, ind: index),
    );
  }
}

class Grid extends StatelessWidget {
  final int crossAsis;
  final double ratio;
  final int ind;

  const Grid({
    super.key,
    required this.crossAsis,
    required this.ratio,
    required this.ind,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TodoController>();

    return Obx(() {
      final items = controller.filteredTodos;

      if (controller.loading.value) {
        return Center(
          child: SizedBox(
            height: 40,
            width: 40,
            child: CircularProgressIndicator(color: darkOrange),
          ),
        );
      }

      if (items.isEmpty) {
        return const Center(
          child: Text(
            'No Task Found',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
        );
      }

      return GridView.builder(
        padding: const EdgeInsets.only(top: 40),
        itemCount: items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAsis,
          childAspectRatio: ratio,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: Duration(milliseconds: 400 + (index * 80)),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 20 * (1 - value)),
                  child: Transform.scale(
                    scale: 0.95 + (value * 0.05),
                    child: child,
                  ),
                ),
              );
            },
            child: TaskDetailContainer(item: item, index: index, ind: ind),
          );
        },
      );
    });
  }
}
