import 'package:detect_ovarian_cancer/core/constants/app_constants.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/view_models/cubit/on_boarding_cubit.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/views/widgets/on_boarding_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnBoardingPageViewBuilder extends StatelessWidget {
  const OnBoardingPageViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    var list = AppConstants.onBoardingList;
    var cubit = context.read<OnBoardingCubit>();
    return PageView.builder(
      controller: cubit.pageController,
      itemCount: list.length,
      onPageChanged: (index) => cubit.onPageChanged(index),
      itemBuilder: (context, index) =>
          OnBoardingStep(onBoardingStepModel: list[index]),
    );
  }
}
