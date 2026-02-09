import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result_details/views/widgets/info_title.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';

class AnalysisResultDetailsScreenBody extends StatelessWidget {
  const AnalysisResultDetailsScreenBody({
    super.key,
    required this.analysisResult,
  });

  final AnalysisResultModel analysisResult;

  @override
  Widget build(BuildContext context) {
    return GradientBody(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.05,
            vertical: SizeConfig.height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  analysisResult.scanImage ?? '',
                  height: SizeConfig.height * 0.3,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.broken_image, size: SizeConfig.width * 0.2, color: Colors.white),
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              Text(
                "Analysis Result",
                style: AppTextStyles.title24WhiteW500.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.025),
              InfoTile(
                title: "Predicted Label",
                value: analysisResult.predicatedLable,
              ),
              InfoTile(
                title: "Description",
                value: analysisResult.predicatedDescription ??
                    "No description available",
                isLongText: true,
              ),
              InfoTile(
                title: "Created At",
                value: analysisResult.createdAt != null
                    ? "${analysisResult.createdAt!.day}/${analysisResult.createdAt!.month}/${analysisResult.createdAt!.year}"
                    : "N/A",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

