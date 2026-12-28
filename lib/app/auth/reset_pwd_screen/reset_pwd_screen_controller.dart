part of 'reset_pwd_screen_view.dart';

class ResetPwdScreenViewController extends GetxController {
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  void resetPassword() {
    final password = passwordController.text;

    if (password.length < 8 || !password.contains(RegExp(r'[0-9]'))) {
      Get.snackbar(
        'Password',
        'Use at least 8 characters with a number.',
        backgroundColor: AppColors.bgbtn,
        colorText: Colors.white,
      );
      return;
    }

    if (password != confirmController.text) {
      Get.snackbar(
        'Password',
        'The two passwords do not match.',
        backgroundColor: AppColors.bgbtn,
        colorText: Colors.white,
      );
      return;
    }

    Get.offAllNamed('/loginScreen');
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmController.dispose();
    super.onClose();
  }
}
