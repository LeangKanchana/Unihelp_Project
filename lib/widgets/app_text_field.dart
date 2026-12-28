import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:unihlep_project/app/shared/themes/app_colors.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.onChanged,
  });

  final String hintText;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure = widget.isPassword;

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
      controller: widget.controller,
      obscureText: _obscure,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      onChanged: widget.onChanged,
      cursorColor: AppColors.mainTxt,
      style: GoogleFonts.fredoka(fontSize: 16.5, color: AppColors.mainTxt),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: GoogleFonts.fredoka(fontSize: 16, color: AppColors.hinttxt),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        enabledBorder: _border(AppColors.borderColor),
        focusedBorder: _border(AppColors.mainTxt),
        errorBorder: _border(Colors.redAccent),
        focusedErrorBorder: _border(Colors.redAccent),
        suffixIcon: widget.isPassword ? _buildEyeButton() : null,
      ),
    );
  }

  Widget _buildEyeButton() {
    return IconButton(
      onPressed: () => setState(() => _obscure = !_obscure),
      icon: Image.asset(
        _obscure
            ? 'assets/images/auth_img/eye-off.png'
            : 'assets/images/auth_img/eye.png',
        width: 23,
        height: 23,
      ),
    );
  }
}
