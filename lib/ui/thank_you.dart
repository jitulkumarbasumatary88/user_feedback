import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:user_feedback/bloc/feedback_bloc.dart';
import 'package:user_feedback/bloc/feedback_event.dart';
import 'package:user_feedback/bloc/feedback_state.dart';
import 'package:user_feedback/core/app_color.dart';
import 'package:user_feedback/core/app_routes.dart';
import 'package:user_feedback/core/app_space.dart';
import 'package:user_feedback/core/app_text_style.dart';
import 'package:user_feedback/shared/app_button.dart';

class ThankYou extends StatelessWidget {
  const ThankYou({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: Padding(
        padding: AppSpace.lastScreenPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1000),
              curve: const Interval(0.35, 1.0, curve: Curves.elasticOut),
              builder: (_, val, child) =>
                  Transform.scale(scale: val, child: child),
              child: Icon(
                Icons.celebration_rounded,
                size: 60,
                color: AppColor.blue,
              ),
            ),

            AppSpace.h10,

            Text(
              'Feedback submitted',
              style: AppTextStyle.heading,
              textAlign: TextAlign.center,
            ),

            AppSpace.h10,

            Text(
              'Thank you for sharing your feedback. It helps us improve!',
              textAlign: TextAlign.center,
              style: AppTextStyle.title.copyWith(color: AppColor.grey),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: AppSpace.allPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BlocConsumer<FeedbackBloc, FeedbackState>(
              listener: (context, state) {
                if (state.exportedFile != null) {
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Saved to Downloads: ${state.exportedFile}',
                      ),
                    ),
                  );
                } else if (state.error != null) {
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(state.error!)));
                }
              },
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(
                    heightFactor: 1,
                    child: CircularProgressIndicator(),
                  );
                }
                return AppButton(
                  onTap: () =>
                      context.read<FeedbackBloc>().add(ExportCsvRequested()),
                  color: AppColor.grey100,
                  child: Text(
                    'Export CSV',
                    textAlign: TextAlign.center,
                    style: AppTextStyle.title.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),

            AppSpace.h10,

            AppButton(
              onTap: () => AppRoutes.toUserDetail(context),
              color: AppColor.blue,
              child: Text(
                'Done',
                textAlign: TextAlign.center,
                style: AppTextStyle.title.copyWith(
                  color: AppColor.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
