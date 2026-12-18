import 'package:material_ui/material_ui.dart';
import 'package:user_feedback/ui/bug_description.dart';
import 'package:user_feedback/ui/media_collection.dart';
import 'package:user_feedback/ui/thank_you.dart';
import 'package:user_feedback/ui/user_detail.dart';

class AppRoutes {
  static PageRouteBuilder _route(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0.15, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
          child: child,
        ),
      ),
    );
  }

  static void toUserDetail(BuildContext context) {
    Navigator.pushReplacement(context, _route(const UserDetail()));
  }

  static void toBugDescription(BuildContext context) {
    Navigator.push(context, _route(const BugDescription()));
  }

  static void toMediaCollection(BuildContext context) {
    Navigator.push(context, _route(const MediaCollection()));
  }

  static void toThankYou(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      _route(const ThankYou()),
      (route) => false,
    );
  }
}
