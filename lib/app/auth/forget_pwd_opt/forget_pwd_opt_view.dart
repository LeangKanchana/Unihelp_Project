import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';
import 'package:unihlep_project/widgets/app_button.dart';

part 'forget_pwd_opt_binding.dart';
part 'forget_pwd_opt_controller.dart';

class ForgetPwdOptView extends GetView<ForgetPwdOptViewController> {
  const ForgetPwdOptView({super.key});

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
              SizedBox(height: 25),
              Image.asset('assets/images/auth_img/mailbox.png', height: 110),
              Text(
                'Check Your Email',
                style: _font(22, FontWeight.w700, AppColors.mainTxt),
              ),
              SizedBox(height: 5),
              Text(
                'We sent a 6-digit code to your email fill the 6-digit code\n'
                'below to continue',
                textAlign: TextAlign.center,
                style: _font(
                  12,
                  FontWeight.w500,
                  AppColors.hinttxt2,
                  height: 2,
                ),
              ),
              SizedBox(height: 22),
              _buildCodeBoxes(),
              SizedBox(height: 30),
              AppButton(text: 'Next', onPressed: controller.verify, height: 46),
              SizedBox(height: 16),
              _buildResend(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCodeBoxes() {
    return SizedBox(
      height: 44,
      child: Stack(
        children: [
          Obx(() {
            final code = controller.code.value;

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return Container(
                  width: 42,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: index == code.length
                          ? AppColors.mainTxt
                          : Color(0xFFE7E3D0),
                    ),
                  ),
                  child: Text(
                    index < code.length ? code[index] : '',
                    style: _font(20, FontWeight.w600, AppColors.mainTxt),
                  ),
                );
              }),
            );
          }),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: controller.codeController,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],
                showCursor: false,
                onChanged: (value) => controller.code.value = value,
                onTapOutside: (event) =>
                    FocusManager.instance.primaryFocus?.unfocus(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive it? ",
          style: _font(12.5, FontWeight.w400, AppColors.hinttxt),
        ),
        GestureDetector(
          onTap: controller.resendCode,
          child: Text(
            'Resent code',
            style: _font(12.5, FontWeight.w600, AppColors.mainTxt,letterSpacing: 0.3),
          ),
        ),
      ],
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
}
