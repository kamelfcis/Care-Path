import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:flutter/material.dart';

class GradientBody extends StatelessWidget {
  const GradientBody({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.kPrimaryColor,
            AppColors.kFourthColor,
          ],
          stops: [0.85, 1.0],
        ),
      ),
      child: child,
    );
  }
}
