import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';
import 'package:unihlep_project/widgets/app_button.dart';

part 'pwd_reseted_binding.dart';
part 'pwd_reseted_controller.dart';

class PwdResetedView extends GetView<PwdResetedViewController> {
  const PwdResetedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightMode,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              SizedBox(height: 130),
              _buildCheck(),
              Text(
                'Your Password Reset',
                style: _font(20, FontWeight.w700, AppColors.mainTxt),
              ),
              SizedBox(height: 8),
              Text(
                'Your password has been reset successfully. You can now\n'
                'log in with your new password.',
                textAlign: TextAlign.center,
                style: _font(
                  12.5,
                  FontWeight.w500,
                  AppColors.hinttxt2,
                  letterSpacing: 0.3,
                ),
              ),
              SizedBox(height: 30),
              AppButton(
                text: 'Back go Login',
                onPressed: controller.goToLogin,
                fontSize: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheck() {
    return SizedBox(
      width: 140,
      height: 140,
      child: FadeTransition(
        opacity: controller.opacity,
        child: ScaleTransition(
          scale: controller.scale,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/images/auth_img/check.png',
                width: 140,
                height: 140,
              ),
              FadeTransition(
                opacity: controller.starOpacity,
                child: Image.asset(
                  'assets/images/auth_img/check_star.png',
                  width: 140,
                  height: 140,
                ),
              ),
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
    double? letterSpacing,
  }) {
    return GoogleFonts.fredoka(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }
}
