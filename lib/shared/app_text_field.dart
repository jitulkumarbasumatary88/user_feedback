import 'package:material_ui/material_ui.dart';
import 'package:user_feedback/core/app_color.dart';
import 'package:user_feedback/core/app_text_style.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final int? maxLines;
  final String hintText;
  final Widget? prefix;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    required this.controller,
    this.maxLines = 1,
    required this.hintText,
    this.prefix,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      cursorColor: AppColor.black,
      keyboardType: keyboardType,
      style: AppTextStyle.subTitle,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyle.subTitle.copyWith(color: AppColor.grey),
        prefixIcon: prefix,
        filled: true,
        fillColor: AppColor.grey100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
