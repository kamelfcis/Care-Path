import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevated_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/clipped_header.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/continue_as_guest_button.dart';
import 'package:flutter/material.dart';

class SignOrGuestScreenBody extends StatelessWidget {
  const SignOrGuestScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const ClippedHeader(heightFactor: 0.55),
          SizedBox(height: SizeConfig.height * 0.025),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.08,
            ),
            child: Text(
              "Welcome to Ovarian Cancer Detection",
              textAlign: TextAlign.center,
              style: AppTextStyles.title24PrimaryColorBold,
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.03),
          CustomElevatedButton(
            name: 'Sign In',
            onPressed: () {
              context.pushScreen(RouteNames.signInScreen);
            },
            width: SizeConfig.width * 0.8,
            hPadding: SizeConfig.width * 0.03,
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          CustomElevatedButton(
            name: 'Sign Up',
            onPressed: () {
              context.pushScreen(RouteNames.signUpScreen);
            },
            width: SizeConfig.width * 0.8,
            hPadding: SizeConfig.width * 0.03,
          ),
          SizedBox(height: SizeConfig.height * 0.015),
          ContinueAsGuestButton(),
        ],
      ),
    );
  }
}

