part of 'forget_pwd_screen_view.dart';

class ForgetPwdScreenViewController extends GetxController {
  final emailController = TextEditingController();

  void sendCode() {
    final email = emailController.text.trim();

    if (!GetUtils.isEmail(email)) {
      Get.snackbar('Forgot Password', 'Enter a valid email.',backgroundColor: AppColors.bgbtn,colorText: Colors.white);
      return;
    }

    Get.toNamed('/forgetPwdScreen', arguments: email);
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
