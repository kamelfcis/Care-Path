import 'package:detect_ovarian_cancer/core/constants/app_constants.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/view_models/cubit/on_boarding_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomSmoothPageIndecator extends StatelessWidget {
  const CustomSmoothPageIndecator({super.key});

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: context.read<OnBoardingCubit>().pageController,
      count: AppConstants.onBoardingList.length,
      effect: ExpandingDotsEffect(
        expansionFactor: 4,
        spacing: SizeConfig.width * 0.02,
        dotHeight: SizeConfig.height * 0.01,
        dotWidth: SizeConfig.height * 0.015,
        dotColor: Colors.white54,
        activeDotColor: AppColors.kFourthColor,
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 500.ms)
        .move(begin: const Offset(0, 10), end: Offset.zero);
  }
}
