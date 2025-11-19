import '../../../utils/app_imports.dart';

class DescriptionInput extends StatefulWidget {
  final TextEditingController controller;

  const DescriptionInput({super.key, required this.controller});

  @override
  State<DescriptionInput> createState() => _DescriptionInputState();
}

class _DescriptionInputState extends State<DescriptionInput> {
  final controller = Get.put(TodoController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: defaultPadding / 2,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              'Description',
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
          Obx(() => TextInputField(
                controller: widget.controller,
                hint: 'Description',
                focus: controller.descriptionFocus.value,
                onTap: () => controller.setDescriptionFocus(),
              ))
        ],
      ),
    );
  }
}
