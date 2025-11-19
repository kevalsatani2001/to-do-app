import '../utils/app_imports.dart';

class SplashServices {
  static void checkLogin() async {
    Timer(const Duration(milliseconds: 2000), () {
      FirebaseAuth.instance.authStateChanges().listen((user) {
        if (user == null) {
          Get.offAllNamed('/signin');
        } else {
          Get.offAllNamed('/home');
        }
      });
    });
  }
}
