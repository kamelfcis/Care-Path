import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class SignInHeader extends StatelessWidget {
  const SignInHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.05,
        vertical: SizeConfig.height * 0.03,
      ),
      decoration: BoxDecoration(
        color: Colors.white10.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Image.asset(
            AppImages.magicImage,
            height: SizeConfig.height * 0.065,
            fit: BoxFit.contain,
          ),
          SizedBox(height: SizeConfig.height * 0.025),
          Text(
            "Welcome Back",
            style: AppTextStyles.title20WhiteW500,
          ),
          SizedBox(height: SizeConfig.height * 0.005),
          Text("Sign in to continue to Care Path AI",
              style: AppTextStyles.title16White70),
        ],
      ),
    );
  }
}
