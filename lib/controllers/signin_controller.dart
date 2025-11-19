import '../utils/app_imports.dart';

class SigninController extends GetxController {
  final email = TextEditingController();
  final password = TextEditingController();

  RxBool loading = false.obs;
  RxBool emailFocus = false.obs;
  RxBool passwordFocus = false.obs;
  RxBool correctEmail = false.obs;
  RxBool showPassword = true.obs;

  void setLoading(bool v) => loading.value = v;

  Future<void> loginAccount() async {
    final em = email.text.trim();
    final pw = password.text;

    if (!Utils.validateEmail(em)) {
      Utils.showSnackBar(
        'Warning',
        'Enter valid email',
        const Icon(FontAwesomeIcons.triangleExclamation, color: Colors.red),
      );
      return;
    }

    if (pw.length < 6) {
      Utils.showSnackBar(
        'Warning',
        'Password must be at least 6 characters',
        const Icon(FontAwesomeIcons.triangleExclamation, color: Colors.red),
      );
      return;
    }

    try {
      setLoading(true);

      final UserCredential cred =
          await FirebaseService.loginAccount(email: em, password: pw);

      await Future.delayed(const Duration(milliseconds: 200));

      final user = FirebaseAuth.instance.currentUser ?? cred.user;

      if (user == null) {
        setLoading(false);
        Utils.showSnackBar(
          'Error',
          'Login failed: user not available',
          const Icon(FontAwesomeIcons.triangleExclamation, color: Colors.red),
        );
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('UID', user.uid);
      await prefs.setString('USER_NAME', user.displayName ?? '');

      try {
        final token = await user.getIdToken(true);
        if (token != null) {
          await prefs.setString('TOKEN', token);
        }
      } catch (_) {}

      setLoading(false);
      Get.offAllNamed('/home');
    } catch (e) {
      setLoading(false);
      Utils.showSnackBar(
        'Error',
        e.toString(),
        const Icon(FontAwesomeIcons.triangleExclamation, color: Colors.red),
      );
    }
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('UID');
    await prefs.remove('TOKEN');
    await prefs.remove('USER_NAME');
    Get.offAllNamed('/signin');
  }

  void validateEmail() {
    correctEmail.value = Utils.validateEmail(email.text);
  }

  void onFocusEmail() {
    emailFocus.value = true;
    passwordFocus.value = false;
  }

  void onFocusPassword() {
    emailFocus.value = false;
    passwordFocus.value = true;
  }

  void onTapOutside(BuildContext context) {
    emailFocus.value = false;
    passwordFocus.value = false;
    FocusScope.of(context).unfocus();
  }
}
