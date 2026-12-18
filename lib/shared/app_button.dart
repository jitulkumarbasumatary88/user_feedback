import 'package:material_ui/material_ui.dart';
import 'package:user_feedback/core/app_color.dart';
import 'package:user_feedback/core/app_space.dart';

class AppButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color? color;
  final BorderRadius? borderRadius;
  final Widget? child;

  const AppButton({
    super.key,
    required this.onTap,
    this.color,
    this.borderRadius,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final finalBr = borderRadius ?? BorderRadius.circular(12);

    return InkWell(
      borderRadius: finalBr,
      onTap: onTap,
      child: Container(
        padding: AppSpace.svPadding,
        width: double.infinity,
        decoration: BoxDecoration(
          color: color ?? AppColor.blue,
          borderRadius: finalBr,
        ),
        child: child,
      ),
    );
  }
}
