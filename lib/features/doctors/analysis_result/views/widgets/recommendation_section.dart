import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:flutter/material.dart';

class RecommendationSection extends StatelessWidget {
  const RecommendationSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Row(
        children: [
          Icon(Icons.info, color: Colors.white),
          SizedBox(width: SizeConfig.width * 0.03),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Recommendation",
                  style: AppTextStyles.title16White500),
              Text("Regular monitoring recommended",
                  style: AppTextStyles.title16White70),
            ],
          )
        ],
      ),
    );
  }
}

