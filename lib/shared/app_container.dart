import 'package:material_ui/material_ui.dart';
import 'package:user_feedback/core/app_space.dart';

class AppContainer extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final BorderRadius? borderRadius;
  final Widget? child;

  const AppContainer({
    super.key,
    this.padding,
    this.color,
    this.borderRadius,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? AppSpace.allPadding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
