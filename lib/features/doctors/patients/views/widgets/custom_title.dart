import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  const CustomTitle({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.05,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.04,
        vertical: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        color: AppColors.kPrimaryContainerColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(54),
          bottomRight: Radius.circular(54),
        ),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Center(
        child: Text(
          title,
          style: AppTextStyles.title20WhiteW500,
        ),
      ),
    );
  }
}
