part of 'login_screen_view.dart';

class LoginScreenViewController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (!GetUtils.isEmail(email) || password.isEmpty) {
      Get.snackbar(
        'Log In',
        'Enter a valid email and your password.',
        backgroundColor: AppColors.bgbtn,
        colorText: Colors.white,
      );
      return;
    }

    Get.offAllNamed('/home');
  }

  void goToForgotPassword() => Get.toNamed('/forgetPwdScreen');

  void goToRegister() => Get.toNamed('/signupScreen');

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
