part of 'forget_pwd_opt_view.dart';

class ForgetPwdOptViewController extends GetxController {
  final codeController = TextEditingController();
  final code = ''.obs;

  void verify() {
    if (code.value.length < 6) {
      Get.snackbar(
        'Check Your Email',
        'Enter all 6 digits.',
        backgroundColor: AppColors.bgbtn,
        colorText: Colors.white,
      );
      return;
    }

    // TODO: check the code with your server before moving on.
    // Change this to your new password route name.
    Get.toNamed('/resetPwdScreen');
  }

  void resendCode() {
    codeController.clear();
    code.value = '';
    // TODO: ask your server to send a new code.
  }

  @override
  void onClose() {
    codeController.dispose();
    super.onClose();
  }
}
