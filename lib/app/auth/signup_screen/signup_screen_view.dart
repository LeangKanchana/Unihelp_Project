import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/routes/app_routes.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';
import 'package:unihlep_project/widgets/app_button.dart';
import 'package:unihlep_project/widgets/app_text_field.dart';

part 'signup_screen_binding.dart';
part 'signup_screen_controller.dart';

class SignupScreenView extends GetView<SignupScreenViewController> {
  const SignupScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [buildHearder(), SizedBox(height: 26), _buildtxt()],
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
          'UniHelp',
          style: GoogleFonts.fredoka(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: AppColors.mainTxt,
          ),
        ),
      ],
    );
  }

  Widget _buildtxt() {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Create your account',
          style: GoogleFonts.fredoka(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.mainTxt,
          ),
        ),
        SizedBox(height: 18),
        AppTextField(
          hintText: "Full name",
          controller: controller.nameController,
          keyboardType: TextInputType.name,
        ),
        SizedBox(height: 10),
        AppTextField(
          hintText: "Email",
          controller: controller.emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 10),
        AppTextField(
          hintText: "Password",
          controller: controller.passwordController,
          keyboardType: TextInputType.visiblePassword,
          isPassword: true,
        ),
        SizedBox(height: 10),
        AppTextField(
          hintText: "Confirm Password",
          controller: controller.confirmPasswordController,
          keyboardType: TextInputType.visiblePassword,
          isPassword: true,
          textInputAction: TextInputAction.done,
        ),
        SizedBox(height: 12),
        _buildAgreement(),
        SizedBox(height: 28),
        AppButton(
          text: "Sign Up",
          onPressed: () => Get.offNamed(AppRoutes.loginScreen),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Already have an account? ',
              style: GoogleFonts.fredoka(
                fontSize: 12.5,
                color: AppColors.hinttxt,
              ),
            ),
            GestureDetector(
              onTap: () => Get.offNamed(AppRoutes.loginScreen),
              child: Text(
                'Log In',
                style: GoogleFonts.fredoka(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.mainTxt,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAgreement() {
    final grey = GoogleFonts.fredoka(
      fontSize: 12.5,
      color: AppColors.hinttxt,
      fontWeight: FontWeight.w400,
    );
    final green = GoogleFonts.fredoka(
      fontSize: 12.5,
      color: AppColors.mainTxt,
      fontWeight: FontWeight.w500,
    );

    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Obx(
            () => Checkbox(
              value: controller.isAgreed.value,
              activeColor: AppColors.mainTxt,
              checkColor: Colors.white,
              side: BorderSide(color: Color(0xFF9B8A82), width: 1.5),
              onChanged: (value) => controller.isAgreed.value = value ?? false,
            ),
          ),
        ),
        SizedBox(width: 6),
        Expanded(
          child: Wrap(
            children: [
              Text('I agree to the ', style: grey),
              GestureDetector(child: Text('Terms of Service', style: green)),
              Text(' and ', style: grey),
              GestureDetector(child: Text('Privacy Policy', style: green)),
            ],
          ),
        ),
      ],
    );
  }
}
