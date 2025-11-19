import '../utils/app_imports.dart';

class SignupController extends GetxController {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  RxBool nameFocus = false.obs;
  RxBool emailFocus = false.obs;
  RxBool passwordFocus = false.obs;
  RxBool correctName = false.obs;
  RxBool correctEmail = false.obs;
  RxBool showPassword = true.obs;
  RxBool loading = false.obs;

  void setLoading(bool v) => loading.value = v;

  Future<void> createAccount() async {
    final nm = name.text.trim();
    final em = email.text.trim();
    final pw = password.text;

    if (nm.length < 3) {
      Utils.showSnackBar(
        'Warning',
        'Enter valid name',
        const Icon(FontAwesomeIcons.triangleExclamation, color: Colors.red),
      );
      return;
    }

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

      final cred = await FirebaseService.createAccount(
        name: nm,
        email: em,
        password: pw,
      );

      final token = await cred.user?.getIdToken();

      if (token != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('TOKEN', token);
        await prefs.setString('USER_NAME', nm);
        await prefs.setString('UID', cred.user!.uid);
      }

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

  void validateEmail() {
    correctEmail.value = Utils.validateEmail(email.text);
  }

  void validateName() {
    correctName.value = name.text.length > 5;
  }

  void onTapOutside(BuildContext context) {
    emailFocus.value = false;
    nameFocus.value = false;
    passwordFocus.value = false;
    FocusScope.of(context).unfocus();
  }

  void onFocusEmail() {
    emailFocus.value = true;
    nameFocus.value = false;
    passwordFocus.value = false;
  }

  void onFocusName() {
    emailFocus.value = false;
    nameFocus.value = true;
    passwordFocus.value = false;
  }

  void onFocusPassword() {
    emailFocus.value = false;
    nameFocus.value = false;
    passwordFocus.value = true;
  }
}
