import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HaveAccountOrNot extends StatelessWidget {
  const HaveAccountOrNot({
    super.key,
    required this.title,
    required this.btnTitle,
    this.onPressed,
  });

  final String title;
  final String btnTitle;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.height < 700;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: AppTextStyles.title16White70.copyWith(
            fontSize: isSmallScreen ? 13 : 14,
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: 1300.ms),
        GestureDetector(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Text(
              btnTitle,
              style: AppTextStyles.title16White500.copyWith(
                fontSize: isSmallScreen ? 14 : 15,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Colors.white,
              ),
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: 1400.ms)
            .scale(
              begin: const Offset(0.9, 0.9),
              end: const Offset(1, 1),
              duration: 400.ms,
              delay: 1400.ms,
            ),
      ],
    );
  }
}
