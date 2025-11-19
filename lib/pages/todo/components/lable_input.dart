import '../../../utils/app_imports.dart';

class LabelInput extends StatefulWidget {
  final TextEditingController controller;

  const LabelInput({super.key, required this.controller});

  @override
  State<LabelInput> createState() => _LabelInputState();
}

class _LabelInputState extends State<LabelInput> {
  final controller = Get.put(TodoController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Label',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: defaultPadding / 2),
          TextInputField(
              controller: widget.controller,
              hint: 'Enter Label',
              onTap: () => controller.setLabelFocus(),
              focus: controller.labelFocus.value),
        ],
      ),
    );
  }
}
