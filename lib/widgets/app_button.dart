import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.width = double.infinity,
    this.height = 48,
    this.fontSize = 19,
  });

  final String text;
  final VoidCallback? onPressed;

  /// true = white button with a border, false = green button.
  final bool isOutlined;
  final double width;
  final double height;
  final double fontSize;

  // static const _green = Color(0xFF4A7453);
  static const _borderColor = Color(0xFFE7E3D0);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? Colors.white : AppColors.bgbtn,
          foregroundColor: isOutlined ? AppColors.mainTxt : Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          side: isOutlined ? const BorderSide(color: _borderColor) : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(isOutlined ? 6 : 12),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.fredoka(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
