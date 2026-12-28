import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';

part 'splash_screen_binding.dart';
part 'splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenViewController> {
  const SplashScreenView({super.key});

  // static const _green = Color(0xFF33573F);
  static const _owlSize = 167.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgsplash,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;

          return AnimatedBuilder(
            animation: controller.animation,
            builder: (context, owl) {
              final time = controller.seconds;
              final position = controller.owlPosition(time);

              return Stack(
                children: [
                  Positioned(
                    left: position.dx * width - _owlSize / 2,
                    top: position.dy * height - _owlSize / 2,
                    child: Transform.rotate(
                      angle: controller.owlTurns(time) * 2 * math.pi,
                      child: owl,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: controller.titleTop(time) * height,
                    child: _Title(color: AppColors.mainTxt),
                  ),
                ],
              );
            },
            child: Image.asset(
              'assets/images/splash_img/mascot.png',
              width: _owlSize,
              height: _owlSize,
              fit: BoxFit.contain,
            ),
          );
        },
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'UniHelp',
          style: GoogleFonts.fredoka(
            fontSize: 42,
            height: 1.1,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        SizedBox(height: 5),
        Text(
          'Find your university in Cambodia',
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }
}
