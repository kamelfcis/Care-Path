import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:flutter/material.dart';

class ClassificationSection extends StatelessWidget {
  const ClassificationSection({
    super.key,
    required this.predicatedLable,
  });
  final String predicatedLable;
  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Column(
        children: [
          Row(
            children: [
              Image.asset(AppImages.scanCompleteImage,
                  height: SizeConfig.height * 0.07,
                  fit: BoxFit.contain),
              SizedBox(width: SizeConfig.width * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Classification",
                      style: AppTextStyles.title14White70),
                  Text(predicatedLable,
                      style: AppTextStyles.title20WhiteW500),
                ],
              )
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Confidence Level",
                  style: AppTextStyles.title14White70),
              Text("94.7%", style: AppTextStyles.title16White500),
            ],
          )
        ],
      ),
    );
  }
}
