import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/widgets/analysis_details_info_row.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:flutter/material.dart';

class AnalysisDetails extends StatelessWidget {
  const AnalysisDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Analysis Details',
            style: AppTextStyles.title18WhiteW500,
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          AnalysisDetailsInfoRow(
            image: AppImages.imageQualityImage,
            title: "Image Quality",
            value: "Excellent",
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          AnalysisDetailsInfoRow(
            image: AppImages.processingTimeImage,
            title: "Processing Time",
            value: "2.3s",
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          AnalysisDetailsInfoRow(
            image: AppImages.modelVersionImage,
            title: "Model Version",
            value: "v2.4.1",
          ),
        ],
      ),
    );
  }
}

