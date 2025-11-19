import '../../utils/app_imports.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const BackColors(),
          SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: !Responsive.isTablet(context)
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                if (Responsive.isTablet(context))
                  SizedBox(
                    width: 60,
                  ),
                Expanded(child: SignInBody()),
                if (Responsive.isTablet(context))
                  Expanded(child: Image.asset('assets/images/2.png')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
