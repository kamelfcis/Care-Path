import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/constants/app_constants.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/view_models/cubit/on_boarding_cubit.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/views/widgets/custom_smooth_page_indecator.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/views/widgets/on_boarding_header.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/views/widgets/on_boarding_page_view.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnBoardingScreenBody extends StatelessWidget {
  const OnBoardingScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnBoardingCubit, int>(
      listener: (context, state) {
        if (state == AppConstants.onBoardingList.length) {
          getIt<CacheHelper>().setOnBoardingSeen(true);
          context.pushReplacementScreen(
            RouteNames.signOrGuestScreen,
          );
        }
      },
      child: GradientBody(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.05,
              vertical: SizeConfig.height * 0.02,
            ),
            child: Column(
              children: [
                OnBoardingHeader(),
                SizedBox(height: SizeConfig.height * 0.02),
                const Expanded(child: OnBoardingPageViewBuilder()),
                SizedBox(height: SizeConfig.height * 0.02),
                CustomSmoothPageIndecator(),
                SizedBox(height: SizeConfig.height * 0.05),
                BlocBuilder<OnBoardingCubit, int>(
                  buildWhen: (previous, current) =>
                      previous == AppConstants.onBoardingList.length-1 ||
                      current == AppConstants.onBoardingList.length-1,
                  builder: (context, state) {
                    return CustomElevatedButtonWithIcon(
                      title: state == AppConstants.onBoardingList.length-1
                          ? "Get Started"
                          : "Next",
                      icon: Icons.arrow_forward,
                      onPressed: () {
                        context.read<OnBoardingCubit>().nextPage();
                      },
                    );
                  },
                ).animate().fadeIn(duration: 600.ms, delay: 400.ms).move(
                    begin: const Offset(0, 30),
                    end: Offset.zero,
                    curve: Curves.easeOut),
                SizedBox(height: SizeConfig.height * 0.02),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
