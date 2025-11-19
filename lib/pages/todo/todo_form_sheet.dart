// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import '../../../utils/app_imports.dart';

class TodoFormSheet extends StatefulWidget {
  final TodoItem? editItem;

  const TodoFormSheet({this.editItem, super.key});

  @override
  State<TodoFormSheet> createState() => _TodoFormSheetState();
}

class _TodoFormSheetState extends State<TodoFormSheet> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _desc = TextEditingController();
  TodoStatus? _status;
  int _minutes = 0;
  int _seconds = 30;

  @override
  void initState() {
    super.initState();
    if (widget.editItem != null) {
      final i = widget.editItem!;
      _title.text = i.title;
      _desc.text = i.description;
      _minutes = i.durationSeconds ~/ 60;
      _seconds = i.durationSeconds % 60;
      _status = widget.editItem!.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<TodoController>();

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      child: Container(
        width: Responsive.isLargeTablet(context)
            ? MediaQuery.sizeOf(context).width / 2.5
            : Responsive.isTablet(context)
                ? MediaQuery.sizeOf(context).width / 1.6
                : MediaQuery.sizeOf(context).width,
        color: Colors.white,
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25),
              LabelInput(controller: _title),
              DescriptionInput(controller: _desc),
              const SizedBox(height: 25),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Duration',
                  style: TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey.shade100,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: DropdownButtonFormField<int>(
                          value: _minutes,
                          decoration: const InputDecoration(
                            labelText: 'Minutes',
                            border: InputBorder.none,
                          ),
                          items: List.generate(
                              6,
                              (i) => DropdownMenuItem(
                                  value: i, child: Text('$i min'))),
                          onChanged: (v) => setState(() => _minutes = v ?? 0),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey.shade100,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: DropdownButtonFormField<int>(
                          value: _seconds,
                          decoration: const InputDecoration(
                            labelText: 'Seconds',
                            border: InputBorder.none,
                          ),
                          items: [0, 15, 30, 45]
                              .map((s) => DropdownMenuItem(
                                  value: s, child: Text('$s sec')))
                              .toList(),
                          onChanged: (v) => setState(() => _seconds = v ?? 0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              if (widget.editItem != null) ...[
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Status',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade100,
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: DropdownButtonFormField<TodoStatus>(
                      value: _status,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                      items: TodoStatus.values
                          .map((s) => DropdownMenuItem(
                                value: s,
                                child: Text(s.name.toUpperCase()),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() => _status = v),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              CreateTaskButton(
                isEdit: widget.editItem != null,
                onTap: () async {
                  if (_title.text.trim().isEmpty || _desc.text.trim().isEmpty) {
                    Get.snackbar(
                        'Warning', 'Please enter title and description');
                    return;
                  }

                  final total = _minutes * 60 + _seconds;

                  if (total <= 0 || total > 300) {
                    Get.snackbar('Warning',
                        'Duration must be between 1 second and 5 minutes',
                        backgroundColor: Colors.red.withOpacity(0.50));
                    return;
                  }

                  if (widget.editItem == null) {
                    await c.addTodo(
                      title: _title.text.trim(),
                      description: _desc.text.trim(),
                      durationSeconds: total,
                    );
                  } else {
                    final i = widget.editItem!;
                    await c.updateTodo(
                      TodoItem(
                        id: i.id,
                        title: _title.text.trim(),
                        description: _desc.text.trim(),
                        durationSeconds: total,
                        remainingSeconds: total,
                        status: _status ?? i.status,
                        startedAt: i.startedAt,
                      ),
                    );
                  }

                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
