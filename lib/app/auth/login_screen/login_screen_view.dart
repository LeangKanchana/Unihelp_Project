import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';
import 'package:unihlep_project/widgets/app_button.dart';
import 'package:unihlep_project/widgets/app_text_field.dart';

part 'login_screen_binding.dart';
part 'login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenViewController> {
  const LoginScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightMode,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                SizedBox(height: 28),
                buildHearder(),
                AppTextField(
                  hintText: 'Email',
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 12),
                AppTextField(
                  hintText: 'Password',
                  controller: controller.passwordController,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                ),
                SizedBox(height: 28),
                AppButton(text: 'Log In', onPressed: controller.login),
                SizedBox(height: 20),
                AppButton(
                  text: 'Forgot Password?',
                  onPressed: controller.goToForgotPassword,
                  isOutlined: true,
                  width: 170,
                  height: 34,
                  fontSize: 14,
                ),
                SizedBox(height: 14),
                _buildCreateAccount(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildHearder() {
    return Column(
      children: [
        Image.asset(
          'assets/images/splash_img/mascot.png',
          width: 120,
          height: 120,
        ),
        Text(
          'Welcome back',
          style: GoogleFonts.fredoka(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: AppColors.mainTxt,
          ),
        ),
      ],
    );
  }

  Widget _buildCreateAccount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'New here? ',
          style: GoogleFonts.fredoka(fontSize: 12.5, color: Color(0xffA9A9A9)),
        ),
        GestureDetector(
          onTap: controller.goToRegister,
          child: Text(
            'Create an account',
            style: GoogleFonts.fredoka(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Color(0xff487451),
            ),
          ),
        ),
      ],
    );
  }
}
