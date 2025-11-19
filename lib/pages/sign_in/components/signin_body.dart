import '../../../utils/app_imports.dart';

class SignInBody extends StatelessWidget {
  SignInBody({super.key});

  final controller = Get.put(SigninController());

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
          const SignInBar(),
          SignInForm(),
          Obx(
            () => AccountButton(
              text: "Login Account",
              loading: controller.loading.value,
              onTap: () {
                controller.loginAccount();
              },
            ),
          ),
          const SizedBox(
            height: 40,
          ),
          Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () => Get.toNamed('/signup'),
                child: RichText(
                    text: const TextSpan(children: [
                  TextSpan(
                      text: 'Don\'t have an account? ',
                      style: TextStyle(
                        color: Colors.grey,
                      )),
                  TextSpan(
                      text: 'Sign up',
                      style: TextStyle(
                        color: Colors.orange,
                      ))
                ])),
              )),
          const SizedBox(
            height: defaultPadding,
          )
        ],
      ),
    );
  }
}
