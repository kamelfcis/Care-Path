import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreenBody extends StatelessWidget {
  const SplashScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBody(
      child: Center(
        child: Image.asset(AppImages.logoWithoutBackgroundImage)
            .animate()
            .fadeIn(duration: 600.ms, curve: Curves.easeOut)
            .move(begin: Offset(0, 20), end: Offset(0, 0), duration: 600.ms),
      ),
    );
  }
}
