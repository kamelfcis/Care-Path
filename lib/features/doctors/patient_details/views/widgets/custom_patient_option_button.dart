import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';

class CustomPatientOptionButton extends StatelessWidget {
  const CustomPatientOptionButton({
    super.key,
    required this.icon,
    this.onPressed,
  });

  final IconData icon;
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.01,
          vertical: SizeConfig.height * 0.005),
      decoration: BoxDecoration(
        color: AppColors.kPrimaryContainerColor,
        border: Border.all(color: Colors.white),
        shape: BoxShape.circle,
      ),
      child: CustomIconButton(
        backgroundColor: AppColors.kPrimaryColor,
        icon: icon,
        onPressed: onPressed,
      ),
    );
  }
}
