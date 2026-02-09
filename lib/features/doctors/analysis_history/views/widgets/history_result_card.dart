import 'package:intl/intl.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';

class HistoryResultCard extends StatelessWidget {
  const HistoryResultCard({
    super.key,
    required this.analysisResultModel,
  });
  final AnalysisResultModel analysisResultModel;
  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Column(
        children: [
          Row(
            children: [
              Image.asset(AppImages.scanCompleteImage,
                  height: SizeConfig.height * 0.07, fit: BoxFit.contain),
              SizedBox(width: SizeConfig.width * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(analysisResultModel.predicatedLable,
                      style: AppTextStyles.title18WhiteW500),
                  Text("94.55% confidence",
                      style: AppTextStyles.title16White70),
                ],
              )
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Row(
            children: [
              Icon(CupertinoIcons.person, color: Colors.white70),
              SizedBox(width: SizeConfig.width * 0.01),
              Text("Patient #${analysisResultModel.patientId!.substring(0, 5)}",
                  style: AppTextStyles.title16White70),
              SizedBox(
                width: SizeConfig.width * 0.08,
              ),
              Icon(CupertinoIcons.calendar, color: Colors.white70),
              SizedBox(width: SizeConfig.width * 0.01),
              Text(DateFormat.yMMMd().format(analysisResultModel.createdAt!),
                  style: AppTextStyles.title16White70),
            ],
          )
        ],
      ),
    );
  }
}
