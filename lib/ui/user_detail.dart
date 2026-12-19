import 'package:country_flags/country_flags.dart';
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

class UserDetail extends StatefulWidget {
  const UserDetail({super.key});

  @override
  State<UserDetail> createState() => _UserDetailState();
}

class _UserDetailState extends State<UserDetail> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppSpace.allPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    'User Details',
                    style: AppTextStyle.title.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                AppSpace.h5,

                Divider(),

                AppSpace.h10,

                Text('First Name', style: AppTextStyle.title),
                AppTextField(
                  controller: firstNameController,
                  hintText: 'Enter your first name',
                ),

                AppSpace.h20,

                Text('Last Name', style: AppTextStyle.title),
                AppTextField(
                  controller: lastNameController,
                  hintText: 'Enter your last name',
                ),

                AppSpace.h20,

                Text('Phone Number', style: AppTextStyle.title),
                Row(
                  children: [
                    AppContainer(
                      color: AppColor.grey100,
                      padding: AppSpace.phnPadding,
                      child: Row(
                        children: [
                          Text('+91'),
                          AppSpace.phnW5,
                          CountryFlag.fromCountryCode(
                            'In',
                            theme: ImageTheme(
                              width: 22,
                              height: 16,
                              shape: RoundedRectangle(3),
                            ),
                          ),
                          AppSpace.phnW5,
                          Icon(Icons.keyboard_arrow_down_rounded),
                        ],
                      ),
                    ),
                    AppSpace.phnW5,
                    Expanded(
                      child: AppTextField(
                        controller: phoneNumberController,
                        prefix: Icon(Icons.phone_outlined),
                        keyboardType: TextInputType.number,
                        hintText: 'Phone number',
                      ),
                    ),
                  ],
                ),

                AppSpace.h20,

                Text('Email', style: AppTextStyle.title),
                AppTextField(
                  controller: emailController,
                  hintText: 'Enter your email',
                  prefix: Icon(Icons.mail_outline_rounded),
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
            if (firstNameController.text.trim().isEmpty ||
                lastNameController.text.trim().isEmpty ||
                phoneNumberController.text.trim().length < 10 ||
                !emailController.text.trim().contains('@')) {
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Please enter valid name, 10-digit phone & email',
                  ),
                ),
              );
              return;
            }
            context.read<FeedbackBloc>().add(
              SaveUserDetails(
                firstName: firstNameController.text.trim(),
                lastName: lastNameController.text.trim(),
                phone: '+91 ${phoneNumberController.text.trim()}',
                email: emailController.text.trim(),
              ),
            );
            AppRoutes.toBugDescription(context);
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
}
