import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:user_feedback/bloc/feedback_bloc.dart';
import 'package:user_feedback/bloc/feedback_event.dart';
import 'package:user_feedback/core/app_color.dart';
import 'package:user_feedback/core/app_routes.dart';
import 'package:user_feedback/core/app_space.dart';
import 'package:user_feedback/core/app_text_style.dart';
import 'package:user_feedback/shared/app_button.dart';
import 'package:user_feedback/shared/app_container.dart';
import 'package:user_feedback/shared/app_text_field.dart';

class BugDescription extends StatefulWidget {
  const BugDescription({super.key});

  @override
  State<BugDescription> createState() => _BugDescriptionState();
}

class _BugDescriptionState extends State<BugDescription> {
  final describeController = TextEditingController();

  @override
  void dispose() {
    describeController.dispose();
    super.dispose();
  }

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final fbState = context.watch<FeedbackBloc>().state;

    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppSpace.allPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                    ),
                    Expanded(
                      child: Text(
                        'Submit Feedback',
                        textAlign: TextAlign.center,
                        style: AppTextStyle.title.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 18),
                  ],
                ),

                AppSpace.h5,

                Divider(),

                AppSpace.h10,

                Text('Contact info', style: AppTextStyle.title),

                AppSpace.h10,

                AppContainer(
                  color: AppColor.grey100,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${fbState.firstName} ${fbState.lastName}',
                        style: AppTextStyle.subTitle,
                      ),
                      AppSpace.h5,
                      Divider(),
                      AppSpace.h5,
                      Text(fbState.email, style: AppTextStyle.subTitle),
                    ],
                  ),
                ),

                AppSpace.h10,

                Text('Select a topic', style: AppTextStyle.title),

                AppSpace.h10,

                AppContainer(
                  color: AppColor.grey100,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildRadioButton('Bug / Error', 1),
                      AppSpace.h5,
                      Divider(),
                      AppSpace.h5,
                      _buildRadioButton('Feature Request', 2),
                      AppSpace.h5,
                      Divider(),
                      AppSpace.h5,
                      _buildRadioButton('Performance / UI Issue', 3),
                      AppSpace.h5,
                      Divider(),
                      AppSpace.h5,
                      _buildRadioButton('Other', 4),
                    ],
                  ),
                ),

                AppSpace.h10,

                Text('Describe your issue', style: AppTextStyle.title),

                AppSpace.h10,

                AppTextField(
                  controller: describeController,
                  maxLines: 5,
                  hintText: 'Describe your issue...',
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: AppSpace.allPadding,
        child: AppButton(
          onTap: () {
            if (selectedIndex == 0 || describeController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Please select a topic and describe your issue',
                  ),
                ),
              );
              return;
            }
            final topics = [
              '',
              'Bug / Error',
              'Feature Request',
              'Performance / UI Issue',
              'Other',
            ];
            context.read<FeedbackBloc>().add(
              SaveBugDetails(
                topic: topics[selectedIndex],
                description: describeController.text.trim(),
              ),
            );
            AppRoutes.toMediaCollection(context);
          },

          color: AppColor.blue,
          child: Text(
            'Continue',
            textAlign: TextAlign.center,
            style: AppTextStyle.title.copyWith(
              color: AppColor.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRadioButton(String text, int index) {
    final isSelected = selectedIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Row(
        children: [
          Expanded(child: Text(text, style: AppTextStyle.subTitle)),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, anim) =>
                ScaleTransition(scale: anim, child: child),
            child: Icon(
              isSelected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              key: ValueKey(isSelected),
              color: isSelected ? AppColor.blue : AppColor.grey,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}
