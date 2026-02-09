import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomIconButton(
            hPadding: SizeConfig.width * 0.00,
            icon: Icons.arrow_back,
            onPressed: () => context.popScreen(),
          ),
          SizedBox(width: SizeConfig.width * 0.03),
          Text("Patients", style: AppTextStyles.title20WhiteW500),
          const Spacer(),
          Icon(
            Icons.group,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}
