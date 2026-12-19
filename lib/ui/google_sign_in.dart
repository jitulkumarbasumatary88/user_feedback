import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:user_feedback/bloc/auth_bloc.dart';
import 'package:user_feedback/bloc/auth_event.dart';
import 'package:user_feedback/bloc/auth_state.dart';
import 'package:user_feedback/core/app_color.dart';
import 'package:user_feedback/core/app_routes.dart';
import 'package:user_feedback/core/app_space.dart';
import 'package:user_feedback/core/app_text_style.dart';
import 'package:user_feedback/shared/app_button.dart';
import 'package:user_feedback/shared/app_container.dart';

class GoogleSignIn extends StatelessWidget {
  const GoogleSignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey100,
      body: Center(
        child: Padding(
          padding: AppSpace.firstScreenPadding,
          child: AppContainer(
            color: AppColor.white,
            padding: AppSpace.firstScreenPadding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Sign in to continue',
                  style: AppTextStyle.heading,
                  textAlign: TextAlign.center,
                ),

                AppSpace.h10,

                Text(
                  'Sign in with Google to share your feedback.',
                  textAlign: TextAlign.center,
                  style: AppTextStyle.title.copyWith(color: AppColor.grey),
                ),

                AppSpace.h30,

                BlocConsumer<AuthBloc, AuthState>(
                  listener: (context, state) {
                    if (state is AuthSuccess) {
                      AppRoutes.toUserDetail(context);
                    } else if (state is AuthFailure) {
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(state.message)));
                    }
                  },

                  builder: (context, state) {
                    if (state is AuthLoading) {
                      return CircularProgressIndicator();
                    }

                    return AppButton(
                      onTap: () {
                        context.read<AuthBloc>().add(GoogleSignInRequested());
                      },
                      color: AppColor.grey100,
                      borderRadius: BorderRadius.circular(30),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ShaderMask(
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (bounds) => LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.red,
                                Colors.amber,
                                Colors.green,
                                Colors.blue,
                              ],
                            ).createShader(bounds),
                            child: FaIcon(FontAwesomeIcons.google, size: 18),
                          ),

                          AppSpace.w10,

                          Text(
                            'Continue with Google',
                            style: AppTextStyle.title.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
