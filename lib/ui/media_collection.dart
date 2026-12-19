import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:user_feedback/bloc/feedback_bloc.dart';
import 'package:user_feedback/bloc/feedback_event.dart';
import 'package:user_feedback/bloc/feedback_state.dart';
import 'package:user_feedback/core/app_color.dart';
import 'package:user_feedback/core/app_routes.dart';
import 'package:user_feedback/core/app_space.dart';
import 'package:user_feedback/core/app_text_style.dart';
import 'package:user_feedback/shared/app_button.dart';
import 'package:user_feedback/shared/app_container.dart';

class MediaCollection extends StatefulWidget {
  const MediaCollection({super.key});

  @override
  State<MediaCollection> createState() => _MediaCollectionState();
}

class _MediaCollectionState extends State<MediaCollection> {
  List<XFile> pickedFiles = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: Padding(
          padding: AppSpace.allPadding,
          child: Column(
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
                      'Attach Media',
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

              AppContainer(
                color: AppColor.grey100,
                child: Column(
                  children: [
                    Icon(
                      Icons.add_photo_alternate_rounded,
                      size: 60,
                      color: AppColor.blue,
                    ),

                    AppSpace.h10,

                    Text(
                      'Add Attachments',
                      style: AppTextStyle.title.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    AppSpace.h10,

                    Text(
                      "If you'd like, upload any helpful screenshots or screen recordings. Do not include any private, sensitive or inappropriate imagery.",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.subTitle.copyWith(
                        color: AppColor.grey,
                      ),
                    ),

                    AppSpace.h30,

                    if (pickedFiles.isNotEmpty)
                      Text(
                        '${pickedFiles.length} ${pickedFiles.length == 1 ? 'file' : 'files'} attached',
                        style: AppTextStyle.subTitle,
                      ),

                    AppSpace.h10,

                    AppButton(
                      onTap: () async {
                        final files = await ImagePicker().pickMultipleMedia();
                        if (files.isNotEmpty) {
                          setState(() => pickedFiles.addAll(files));
                        }
                      },
                      color: AppColor.white,
                      child: Text(
                        'Add Attachment',
                        textAlign: TextAlign.center,
                        style: AppTextStyle.title.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: AppSpace.allPadding,
        child: BlocConsumer<FeedbackBloc, FeedbackState>(
          listener: (context, state) {
            if (state.isSuccess) {
              AppRoutes.toThankYou(context);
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
              onTap: () => context.read<FeedbackBloc>().add(
                SubmitFeedback(
                  filePaths: pickedFiles.map((e) => e.path).toList(),
                ),
              ),
              color: AppColor.blue,
              child: Text(
                'Submit',
                textAlign: TextAlign.center,
                style: AppTextStyle.title.copyWith(
                  color: AppColor.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
