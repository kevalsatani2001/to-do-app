import '../../utils/app_imports.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const BackColors(),
            Row(
              children: [
                if (Responsive.isTablet(context))
                  SizedBox(
                    width: 60,
                  ),
                Expanded(child: SignupBody()),
                if (Responsive.isTablet(context))
                  Expanded(child: Image.asset('assets/images/2.png')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
