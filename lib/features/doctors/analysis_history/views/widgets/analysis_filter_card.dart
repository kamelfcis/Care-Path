import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class AnalysisFilterCard extends StatelessWidget {
  const AnalysisFilterCard({
    super.key,
    required this.isSelected,
    required this.title,
  });

  final bool isSelected;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color:
          isSelected ? AppColors.kPrimaryButtonColor : AppColors.kPrimaryContainerColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.05,
          vertical: SizeConfig.height * 0.01,
        ),
        child: Text(
          title,
          style: AppTextStyles.title16White500,
        ),
      ),
    );
  }
}
