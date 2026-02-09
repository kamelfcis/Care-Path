import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:flutter/material.dart';

class PatientInfoRow extends StatelessWidget {
  const PatientInfoRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });
  final String title;
  final String value;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Row(
        children: [
          Icon(icon, size: SizeConfig.width * 0.07, color: Colors.white),
          SizedBox(width: SizeConfig.width * 0.03),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.title16White70),
              Text(value, style: AppTextStyles.title18WhiteW500),
            ],
          ),
        ],
      ),
    );
  }
}
