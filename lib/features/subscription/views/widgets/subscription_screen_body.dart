import 'dart:ui';

import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/localization/app_translations.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:detect_ovarian_cancer/features/subscription/view_models/subscription_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubscriptionScreenBody extends StatelessWidget {
  const SubscriptionScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    // If we can pop, we're changing plans (came from profile/settings)
    final isChangingPlan = Navigator.of(context).canPop();

    return BlocListener<SubscriptionCubit, SubscriptionState>(
      listener: (context, state) {
        if (state is SubscriptionFreePlanActivated ||
            state is SubscriptionPurchaseSuccess) {
          if (isChangingPlan) {
            context.popScreen();
          } else {
            context.pushAndRemoveUntilScreen(RouteNames.homeScreen);
          }
          CustomQuickAlert.success(
            animationType: CustomQuickAlertAnimationType.scale,
            title: isChangingPlan ? context.tr('plan_updated') : context.tr('welcome_excl'),
            message: isChangingPlan
                ? context.tr('plan_updated_msg')
                : context.tr('subscription_active_msg'),
          );
        }
        if (state is SubscriptionPurchaseFailure) {
          CustomQuickAlert.error(
            animationType: CustomQuickAlertAnimationType.scale,
            title: context.tr('payment_failed'),
            message: state.errorMessage,
          );
        }
      },
      child: GradientBody(
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05,
                vertical: isSmallScreen
                    ? screenHeight * 0.02
                    : screenHeight * 0.03,
              ),
              child: Column(
                children: [
                  // Back button when changing plan
                  if (isChangingPlan)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => context.popScreen(),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.2)),
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: isSmallScreen ? 18 : 20,
                          ),
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .moveX(begin: -20, end: 0),
                  if (isChangingPlan)
                    SizedBox(height: screenHeight * 0.01),
                  // Header
                  _buildHeader(context, screenHeight, screenWidth, isSmallScreen,
                      isChangingPlan: isChangingPlan),
                  SizedBox(
                      height: isSmallScreen
                          ? screenHeight * 0.025
                          : screenHeight * 0.035),
                  // Plan Cards
                  _PlanCard(
                    plan: 'free',
                    title: context.tr('free_plan'),
                    price: '\$0',
                    priceSubtitle: context.tr('forever'),
                    icon: Icons.card_giftcard_rounded,
                    color: Colors.tealAccent,
                    features: [
                      context.tr('scan_per_day_1'),
                      context.tr('chatbot_prompts_5'),
                      context.tr('basic_reports'),
                    ],
                    delay: 200.ms,
                    isPopular: false,
                  ),
                  SizedBox(height: screenHeight * 0.018),
                  _PlanCard(
                    plan: 'advanced',
                    title: context.tr('advanced_plan'),
                    price: '\$15',
                    priceSubtitle: context.tr('per_month'),
                    icon: Icons.rocket_launch_rounded,
                    color: AppColors.kPrimaryButtonColor,
                    features: [
                      context.tr('scans_per_day_15'),
                      context.tr('unlimited_chatbot'),
                      context.tr('detailed_reports'),
                      context.tr('priority_support'),
                    ],
                    delay: 400.ms,
                    isPopular: true,
                  ),
                  SizedBox(height: screenHeight * 0.018),
                  _PlanCard(
                    plan: 'premium',
                    title: context.tr('premium_plan'),
                    price: '\$55',
                    priceSubtitle: context.tr('per_month'),
                    icon: Icons.diamond_rounded,
                    color: AppColors.kFourthButtonColor,
                    features: [
                      context.tr('unlimited_scans'),
                      context.tr('unlimited_chatbot'),
                      context.tr('advanced_ai_analysis'),
                      context.tr('priority_support'),
                      context.tr('early_access_features'),
                    ],
                    delay: 600.ms,
                    isPopular: false,
                  ),
                  SizedBox(height: screenHeight * 0.03),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
      BuildContext context, double screenHeight, double screenWidth, bool isSmallScreen,
      {bool isChangingPlan = false}) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.white.withOpacity(0.05),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 2,
            ),
          ),
          child: Icon(
            Icons.workspace_premium_rounded,
            color: Colors.amber,
            size: isSmallScreen ? 40 : 50,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms)
            .scale(
                begin: const Offset(0.5, 0.5),
                end: const Offset(1, 1),
                duration: 700.ms,
                curve: Curves.elasticOut)
            .shimmer(delay: 1200.ms, duration: 1500.ms),
        SizedBox(height: screenHeight * 0.02),
        Text(
          isChangingPlan ? context.tr('change_your_plan') : context.tr('choose_your_plan'),
          style: TextStyle(
            color: Colors.white,
            fontSize: isSmallScreen ? 26 : 30,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ).animate().fadeIn(duration: 500.ms, delay: 200.ms).moveY(
            begin: 20, end: 0, duration: 500.ms, delay: 200.ms),
        SizedBox(height: screenHeight * 0.008),
        Text(
          isChangingPlan
              ? context.tr('upgrade_switch_subtitle')
              : context.tr('select_plan_subtitle'),
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: isSmallScreen ? 14 : 16,
          ),
          textAlign: TextAlign.center,
        ).animate().fadeIn(duration: 500.ms, delay: 300.ms),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.title,
    required this.price,
    required this.priceSubtitle,
    required this.icon,
    required this.color,
    required this.features,
    required this.delay,
    required this.isPopular,
  });

  final String plan;
  final String title;
  final String price;
  final String priceSubtitle;
  final IconData icon;
  final Color color;
  final List<String> features;
  final Duration delay;
  final bool isPopular;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        final isAnyLoading = state is SubscriptionPurchaseLoading;
        final isThisLoading = isAnyLoading &&
            (state as SubscriptionPurchaseLoading).loadingPlan == plan;

        // Check if this is the current active plan
        final currentPlan =
            context.read<SubscriptionCubit>().currentSubscription?.plan;
        final isCurrentPlan = currentPlan == plan;

        return ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(isSmallScreen ? 18 : 22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isCurrentPlan
                      ? [
                          Colors.greenAccent.withOpacity(0.28),
                          Colors.green.withOpacity(0.12),
                        ]
                      : [
                          Colors.white.withOpacity(isPopular ? 0.22 : 0.14),
                          Colors.white.withOpacity(isPopular ? 0.10 : 0.06),
                        ],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isCurrentPlan
                      ? Colors.greenAccent.withOpacity(0.7)
                      : isPopular
                          ? color.withOpacity(0.6)
                          : Colors.white.withOpacity(0.25),
                  width: isCurrentPlan ? 2.5 : (isPopular ? 2 : 1.5),
                ),
                boxShadow: isCurrentPlan
                    ? [
                        BoxShadow(
                          color: Colors.greenAccent.withOpacity(0.25),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ]
                    : isPopular
                        ? [
                            BoxShadow(
                              color: color.withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ]
                        : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(isSmallScreen ? 10 : 12),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: color.withOpacity(0.3),
                          ),
                        ),
                        child: Icon(
                          icon,
                          color: color,
                          size: isSmallScreen ? 22 : 26,
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.03),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  title,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isSmallScreen ? 18 : 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (isCurrentPlan) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.greenAccent.withOpacity(0.25),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: Colors.greenAccent.withOpacity(0.6),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.check_circle_rounded,
                                          color: Colors.greenAccent,
                                          size: isSmallScreen ? 10 : 12,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          context.tr('current_badge'),
                                          style: TextStyle(
                                            color: Colors.greenAccent,
                                            fontSize: isSmallScreen ? 9 : 10,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ] else if (isPopular) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 3),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [color, color.withOpacity(0.7)],
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      context.tr('popular_badge'),
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isSmallScreen ? 9 : 10,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: price,
                                    style: TextStyle(
                                      color: color,
                                      fontSize: isSmallScreen ? 24 : 28,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' $priceSubtitle',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.5),
                                      fontSize: isSmallScreen ? 13 : 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: isSmallScreen ? 14 : 18),
                  // Divider
                  Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          color.withOpacity(0.3),
                          Colors.white.withOpacity(0.05),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 14 : 18),
                  // Features
                  ...features.map(
                    (feature) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_rounded,
                              color: color,
                              size: isSmallScreen ? 14 : 16,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              feature,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: isSmallScreen ? 13 : 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 14 : 18),
                  // CTA Button
                  SizedBox(
                    width: double.infinity,
                    child: AnimatedScale(
                      scale: isThisLoading ? 0.97 : 1.0,
                      duration: const Duration(milliseconds: 150),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: plan == 'free'
                              ? null
                              : LinearGradient(
                                  colors: [
                                    color,
                                    color.withOpacity(0.7),
                                  ],
                                ),
                          color: plan == 'free'
                              ? Colors.white.withOpacity(0.15)
                              : null,
                          borderRadius: BorderRadius.circular(14),
                          border: plan == 'free'
                              ? Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1.5,
                                )
                              : null,
                          boxShadow: plan != 'free'
                              ? [
                                  BoxShadow(
                                    color: color.withOpacity(0.3),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : null,
                        ),
                        child: ElevatedButton(
                          onPressed: (isAnyLoading || isCurrentPlan)
                              ? null
                              : () {
                                  final cubit =
                                      context.read<SubscriptionCubit>();
                                  if (plan == 'free') {
                                    cubit.activateFreePlan();
                                  } else {
                                    cubit.purchasePlan(plan);
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: EdgeInsets.symmetric(
                              vertical: isSmallScreen
                                  ? screenHeight * 0.016
                                  : screenHeight * 0.018,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: isThisLoading
                              ? SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (isCurrentPlan)
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8),
                                        child: Icon(
                                          Icons.check_circle_rounded,
                                          color: Colors.greenAccent,
                                          size: isSmallScreen ? 18 : 20,
                                        ),
                                      ),
                                    Text(
                                      isCurrentPlan
                                          ? context.tr('current_plan')
                                          : plan == 'free'
                                              ? context.tr('start_free')
                                              : context.tr('subscribe_now'),
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: isSmallScreen ? 15 : 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: delay, curve: Curves.easeOut)
            .moveY(
                begin: 40,
                end: 0,
                duration: 600.ms,
                delay: delay,
                curve: Curves.easeOutCubic)
            .scale(
              begin: const Offset(0.93, 0.93),
              end: const Offset(1, 1),
              duration: 500.ms,
              delay: delay,
            );
      },
    );
  }
}

