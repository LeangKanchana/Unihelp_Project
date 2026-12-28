import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/routes/app_routes.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';
import 'package:unihlep_project/widgets/app_button.dart';
import 'package:unihlep_project/widgets/app_text_field.dart';

part 'forget_pwd_screen_binding.dart';
part 'forget_pwd_screen_controller.dart';

class ForgetPwdScreenView extends GetView<ForgetPwdScreenViewController> {
  const ForgetPwdScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightMode,
      appBar: AppBar(
        backgroundColor: AppColors.lightMode,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 80,
        leading: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(
              Icons.arrow_back_rounded,
              color: AppColors.mainTxt,
              size: 30,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              SizedBox(height: 28),
              Image.asset('assets/images/auth_img/key.png', height: 110),
              Text(
                'Reset your password',
                style: _font(22, FontWeight.w700, AppColors.mainTxt),
              ),
              SizedBox(height: 5),
              Text(
                "Enter your email and we’ll send you a reset code.",
                textAlign: TextAlign.center,
                style: _font(13, FontWeight.w500, AppColors.hinttxt2),
              ),
              SizedBox(height: 30),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'EMAIL ADDRESS',
                  style: _font(
                    12.5,
                    FontWeight.bold,
                    AppColors.hinttxt2,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              SizedBox(height: 10),
              AppTextField(
                hintText: 'UniHelp@gmail.com',
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
              ),
              SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Make sure this is the email you used to register your UniHelp account.',
                  style: _font(12, FontWeight.w400, AppColors.hinttxt),
                ),
              ),
              SizedBox(height: 20),
              AppButton(
                text: 'Send Reset Code',
                onPressed: controller.sendCode,
              ),
              SizedBox(height: 18),
              _buildLoginLink(),
            ],
          ),
        ),
      ),
    );
  }

  TextStyle _font(
    double size,
    FontWeight weight,
    Color color, {
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.fredoka(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Remember your password? ',
          style: _font(12.5, FontWeight.w400, AppColors.hinttxt),
        ),
        GestureDetector(
          onTap: () => Get.offNamed(AppRoutes.loginScreen),
          child: Text(
            'Log In',
            style: _font(12.5, FontWeight.w700, AppColors.mainTxt),
          ),
        ),
      ],
    );
  }
}
