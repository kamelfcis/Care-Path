import 'package:detect_ovarian_cancer/core/components/custom_text_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class HaveAccountOrNot extends StatelessWidget {
  const HaveAccountOrNot({
    super.key,
    required this.title,
    required this.btnTitle,
    this.onPressed,
  });
  final String title;
  final String btnTitle;
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: AppTextStyles.title16White70,
        ),
        CustomTextButton(
          title: btnTitle,
          style: AppTextStyles.title16White500,
          onPressed: onPressed,
        )
      ],
    );
  }
}
