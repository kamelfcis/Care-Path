import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_button.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SignUpScreenBody(),
    );
  }
}

class SignUpScreenBody extends StatelessWidget {
  const SignUpScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientBody(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.05,
            vertical: SizeConfig.height * 0.02,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // ===== Header =====
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.width * 0.05,
                    vertical: SizeConfig.height * 0.03,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white10.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomIconButton(
                        icon: Icons.arrow_back,
                        onPressed: () {
                          context.popScreen();
                        },
                      ),
                      Column(
                        children: [
                          Text(
                            "Create Account",
                            style: AppTextStyles.title20WhiteW500,
                          ),
                          SizedBox(height: SizeConfig.height * 0.005),
                          Text("Join OvaCare AI today",
                              style: AppTextStyles.title16White70),
                        ],
                      ),
                      SizedBox(width: SizeConfig.width * 0.06),
                    ],
                  ),
                ),

                SizedBox(height: SizeConfig.height * 0.04),

                // ===== Form Section =====
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.width * 0.04,
                    vertical: SizeConfig.height * 0.02,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white10.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      CustomTextFormFieldWithTitle(
                        title: "Full Name",
                        hintText: "Dr. John Doe",
                        prefixIcon: Icons.person_outline,
                      ),
                      SizedBox(height: SizeConfig.height * 0.01),
                      CustomTextFormFieldWithTitle(
                        title: "Email Address",
                        hintText: "doctor@hospital.com",
                        prefixIcon: Icons.email_outlined,
                      ),
                      SizedBox(height: SizeConfig.height * 0.01),
                      CustomTextFormFieldWithTitle(
                        title: "Hospital / Organization",
                        hintText: "City General Hospital",
                        prefixIcon: Icons.local_hospital_outlined,
                      ),
                      SizedBox(height: SizeConfig.height * 0.01),
                      CustomTextFormFieldWithTitle(
                        title: "Password",
                        hintText: "Create a password",
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                      ),
                      SizedBox(height: SizeConfig.height * 0.01),
                      CustomTextFormFieldWithTitle(
                        title: "Confirm Password",
                        hintText: "Confirm your password",
                        prefixIcon: Icons.lock_reset_outlined,
                                                isPassword: true,
                      ),
                      SizedBox(height: SizeConfig.height * 0.02),

                      // ===== Checkbox + Terms =====
                      Row(
                        children: [
                          Checkbox(
                            value: false,
                            onChanged: (value) {},
                            fillColor: WidgetStateProperty.all(Colors.white),
                          ),
                          Expanded(
                            child: TermsAndPrivacyText(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: SizeConfig.height * 0.03),

                // ===== Button =====
                CustomElevatedButtonWithIcon(
                  title: "Create Account",
                  icon: Icons.arrow_forward,
                  onPressed: () {},
                ),

                SizedBox(height: SizeConfig.height * 0.01),

                // ===== Footer =====
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: AppTextStyles.title16White70,
                    ),
                    CustomTextButton(
                      title: "Sign In",
                      style: AppTextStyles.title16White500,
                      onPressed: () {
                        context.pushReplacementScreen(RouteNames.signInScreen);
                      },
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 🌈 Widget منفصل للـ Terms and Privacy
class TermsAndPrivacyText extends StatelessWidget {
  const TermsAndPrivacyText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        style: AppTextStyles.title16White70.copyWith(fontSize: 14),
        children: [
          const TextSpan(text: "I agree to the "),
          TextSpan(
            text: "Terms & Conditions",
            style: AppTextStyles.title16White500.copyWith(
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // TODO: Navigate to Terms screen
              },
          ),
          const TextSpan(text: " and "),
          TextSpan(
            text: "Privacy Policy",
            style: AppTextStyles.title16White500.copyWith(
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // TODO: Navigate to Privacy Policy screen
              },
          ),
        ],
      ),
    );
  }
}
