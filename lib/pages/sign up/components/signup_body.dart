import '../../../utils/app_imports.dart';

class SignupBody extends StatelessWidget {
  SignupBody({super.key});

  final controller = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 30,
          ),
          const SignUpBar(),
          InputForm(),
          Obx(
            () => AccountButton(
              text: "Create Account",
              loading: controller.loading.value,
              onTap: () {
                controller.createAccount();
              },
            ),
          ),
          const SizedBox(
            height: 40,
          ),
          Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: RichText(
                    text: const TextSpan(children: [
                  TextSpan(
                      text: 'Already have an account? ',
                      style: TextStyle(
                        color: Colors.grey,
                      )),
                  TextSpan(
                      text: 'Login',
                      style: TextStyle(
                        color: Colors.orange,
                      ))
                ])),
              )),
          SizedBox(
            height: defaultPadding,
          )
        ],
      ),
    );
  }
}
