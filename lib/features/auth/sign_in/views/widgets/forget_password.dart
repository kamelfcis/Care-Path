import 'package:detect_ovarian_cancer/core/components/custom_text_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        CustomTextButton(
          title: "Forgot Password?",
          onPressed: () {},
          style: AppTextStyles.title16White500,
        ),
      ],
    );
  }
}
