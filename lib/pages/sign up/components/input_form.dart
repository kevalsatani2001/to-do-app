import '../../../utils/app_imports.dart';

class InputForm extends StatelessWidget {
  InputForm({super.key});

  final controller = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 40,
        ),
        const Text(
          '  Name',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w400, fontSize: 17),
        ),
        const SizedBox(
          height: 10,
        ),
        Obx(
          () => InputField(
            onTap: () => controller.onFocusName(),
            focus: controller.nameFocus.value,
            hint: "Enter Your Name",
            controller: controller.name,
            correct: controller.correctName.value,
            onChange: controller.validateName,
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          '  Email',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w400, fontSize: 17),
        ),
        const SizedBox(
          height: 10,
        ),
        Obx(() => InputField(
              onTap: () => controller.onFocusEmail(),
              focus: controller.emailFocus.value,
              hint: "abcd@gmail.com",
              controller: controller.email,
              correct: controller.correctEmail.value,
              onChange: controller.validateEmail,
            )),
        const SizedBox(
          height: 20,
        ),
        const Text(
          '  Password',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w400, fontSize: 17),
        ),
        const SizedBox(
          height: 10,
        ),
        Obx(
          () => InputField(
            onTap: () => controller.onFocusPassword(),
            focus: controller.passwordFocus.value,
            hint: "Pick a strong password",
            controller: controller.password,
            hideText: controller.showPassword.value,
            onChange: () {},
            showPass: () => controller.showPassword.toggle(),
          ),
        ),
        const SizedBox(
          height: 40,
        ),
      ],
    );
  }
}
