import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/widgets/white_container_with_opacity.dart';
import 'package:flutter/material.dart';

class AnalysisDetailsInfoRow extends StatelessWidget {
  const AnalysisDetailsInfoRow({
    super.key,
    required this.image,
    required this.title,
    required this.value,
  });
  final String image;
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return WhiteContainerWithOpacity(
      child: Row(
        children: [
          Image.asset(image),
          SizedBox(width: SizeConfig.width * 0.03),
          Text(title, style: AppTextStyles.title14White70),
          Spacer(),
          Text(value, style: AppTextStyles.title16White500),
        ],
      ),
    );
  }
}
