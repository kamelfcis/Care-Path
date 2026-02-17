import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_button.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OnBoardingHeader extends StatelessWidget {
  const OnBoardingHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        CustomTextButton(
          title: "Skip",
          style: AppTextStyles.title18WhiteW500,
          onPressed: () {
            getIt<CacheHelper>().setOnBoardingSeen(true);
            context.pushReplacementScreen(RouteNames.signOrGuestScreen);
          },
        )
            .animate()
            .fadeIn(duration: 500.ms)
            .move(begin: const Offset(20, 0), end: Offset.zero),
      ],
    );
  }
}
