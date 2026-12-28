import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';
import 'package:unihlep_project/widgets/app_button.dart';
import 'package:unihlep_project/widgets/app_text_field.dart';

part 'reset_pwd_screen_binding.dart';
part 'reset_pwd_screen_controller.dart';

class ResetPwdScreenView extends GetView<ResetPwdScreenViewController> {
  const ResetPwdScreenView({super.key});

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
          padding: EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              SizedBox(height: 28),
              Center(
                child: Image.asset(
                  "assets/images/auth_img/lock.png",
                  height: 110,
                ),
              ),
              Text(
                "Create New Password",
                style: GoogleFonts.fredoka(
                  fontSize: 22,
                  color: AppColors.mainTxt,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 3),
              Text(
                "Must be at least 8 characters with a number",
                style: GoogleFonts.fredoka(
                  fontSize: 13,
                  color: AppColors.hinttxt2,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
              SizedBox(height: 30),
              _buildtxtfiled(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildtxtfiled() {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'NEW PASSWORD',
            style: GoogleFonts.fredoka(
              fontSize: 12.5,
              fontWeight: FontWeight.bold,
              color: AppColors.hinttxt2,
              letterSpacing: 1.3,
            ),
          ),
        ),
        SizedBox(height: 10),
        AppTextField(
          hintText: "New Password",
          controller: controller.passwordController,
          isPassword: true,
          textInputAction: TextInputAction.done,
        ),
        SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'CONFIRM PASSWORD',
            style: GoogleFonts.fredoka(
              fontSize: 12.5,
              fontWeight: FontWeight.bold,
              color: AppColors.hinttxt2,
              letterSpacing: 1.3,
            ),
          ),
        ),
        SizedBox(height: 10),
        AppTextField(
          hintText: "Confirm Password",
          controller: controller.confirmController,
          isPassword: true,
          textInputAction: TextInputAction.done,
        ),
        SizedBox(height: 30),
        AppButton(text: "Next", onPressed: controller.resetPassword),
      ],
    );
  }
}
