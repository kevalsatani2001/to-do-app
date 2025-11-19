import '../utils/app_imports.dart';

class Utils {
  static void showSnackBar(String title, String message, Widget icon) {
    Get.showSnackbar(GetSnackBar(
      backgroundColor: darkestBlue,
      title: title,
      isDismissible: true,
      duration: const Duration(milliseconds: 2000),
      icon: icon,
      message: message,
      snackPosition: SnackPosition.BOTTOM,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
    ));
  }

  static Future<bool> showWarningDialog(BuildContext context, String title,
      String msg, String button, VoidCallback onConfirm) async {
    bool confirmed = false;
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(msg),
          actions: [
            TextButton(
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.black),
              ),
              onPressed: () {
                Navigator.of(context).pop();
                confirmed = false;
              },
            ),
            TextButton(
              child: Text(
                button,
                style: TextStyle(color: Colors.orange),
              ),
              onPressed: () {
                onConfirm();
                Navigator.pop(context);
                confirmed = true;
              },
            ),
          ],
        );
      },
    );
    return confirmed;
  }

  static bool validateEmail(String email) {
    return EmailValidator.validate(email);
  }
}
