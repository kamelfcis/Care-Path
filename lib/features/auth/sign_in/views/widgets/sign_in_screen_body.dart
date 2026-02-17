import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/widgets/have_account_or_not.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/widgets/sign_in_form.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/widgets/sign_in_header.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/subscription_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignInScreenBody extends StatelessWidget {
  const SignInScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return BlocListener<SignInCubit, SignInState>(
      listener: (context, state) async {
        if (state is SignInSuccess) {
          // Check if doctor has an active subscription
          final subscriptionService = getIt<SubscriptionService>();
          final doctorId =
              getIt<SupabaseClient>().auth.currentUser?.id ?? '';
          final subscription =
              await subscriptionService.getActiveSubscription(doctorId);

          if (!context.mounted) return;

          if (subscription != null) {
            context.pushAndRemoveUntilScreen(RouteNames.homeScreen);
          } else {
            context.pushAndRemoveUntilScreen(
                RouteNames.subscriptionScreen);
          }
          CustomQuickAlert.success(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Success",
            message: "Login successfully",
          );
        }
        if (state is SignInFailure) {
          CustomQuickAlert.error(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Error",
            message: state.message,
          );
        }
      },
      child: GradientBody(
        child: Stack(
          children: [
            // Decorative floating circles
            ..._buildFloatingCircles(screenWidth, screenHeight),

            // Main content
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.05,
                    vertical: screenHeight * 0.015,
                  ),
                  child: Column(
                    children: [
                      // Back button row
                      Row(
                        children: [
                          CustomIconButton(
                            icon: Icons.arrow_back_ios_new_rounded,
                            onPressed: () {
                              context.popScreen();
                            },
                            iconSize: screenWidth * 0.05,
                          )
                              .animate()
                              .fadeIn(duration: 400.ms, delay: 100.ms)
                              .moveX(begin: -20, end: 0),
                          const Spacer(),
                          // Step indicator
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.shield_outlined,
                                  color: Colors.white.withOpacity(0.8),
                                  size: 14,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Secure Login",
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: isSmallScreen ? 11 : 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          )
                              .animate()
                              .fadeIn(duration: 400.ms, delay: 200.ms)
                              .moveX(begin: 20, end: 0),
                        ],
                      ),

                      SizedBox(height: isSmallScreen ? screenHeight * 0.02 : screenHeight * 0.035),

                      // Header
                      SignInHeader(),

                      SizedBox(height: isSmallScreen ? screenHeight * 0.025 : screenHeight * 0.035),

                      // Form
                      SignInForm(),

                      SizedBox(height: isSmallScreen ? screenHeight * 0.04 : screenHeight * 0.05),

                      // Sign In Button with loading state
                      BlocBuilder<SignInCubit, SignInState>(
                        buildWhen: (previous, current) =>
                            current is SignInLoading || previous is SignInLoading,
                        builder: (context, state) {
                          if (state is SignInLoading) {
                            return Container(
                              width: screenWidth * 0.15,
                              height: screenWidth * 0.15,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.15),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                ),
                              ),
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.5,
                              ),
                            )
                                .animate(onPlay: (controller) => controller.repeat())
                                .shimmer(
                                  duration: 1500.ms,
                                  color: Colors.white.withOpacity(0.3),
                                );
                          }
                          return CustomElevatedButtonWithIcon(
                            title: "Sign In",
                            icon: Icons.login_rounded,
                            onPressed: () {
                              context.read<SignInCubit>().signIn();
                            },
                          )
                              .animate()
                              .fadeIn(
                                duration: 600.ms,
                                delay: 1100.ms,
                                curve: Curves.easeOut,
                              )
                              .moveY(begin: 30, end: 0, duration: 600.ms, delay: 1100.ms)
                              .scale(
                                begin: const Offset(0.85, 0.85),
                                end: const Offset(1, 1),
                                duration: 700.ms,
                                delay: 1100.ms,
                                curve: Curves.elasticOut,
                              )
                              .shimmer(
                                delay: 1800.ms,
                                duration: 1500.ms,
                                color: Colors.white.withOpacity(0.25),
                              );
                        },
                      ),

                      SizedBox(height: isSmallScreen ? screenHeight * 0.015 : screenHeight * 0.02),

                      // Divider with "or"
                      _buildDividerOr(screenWidth, isSmallScreen),

                      SizedBox(height: isSmallScreen ? screenHeight * 0.015 : screenHeight * 0.02),

                      // Footer
                      HaveAccountOrNot(
                        title: "Don't have an account? ",
                        btnTitle: "Sign Up",
                        onPressed: () {
                          context.pushScreen(RouteNames.signUpScreen);
                        },
                      ),

                      SizedBox(height: screenHeight * 0.02),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDividerOr(double screenWidth, bool isSmallScreen) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.white.withOpacity(0.3),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          child: Text(
            "or",
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: isSmallScreen ? 12 : 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(duration: 500.ms, delay: 1200.ms);
  }

  List<Widget> _buildFloatingCircles(double screenWidth, double screenHeight) {
    return [
      // Top-right circle
      Positioned(
        top: -screenHeight * 0.05,
        right: -screenWidth * 0.1,
        child: Container(
          width: screenWidth * 0.4,
          height: screenWidth * 0.4,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.white.withOpacity(0.08),
                Colors.white.withOpacity(0.02),
                Colors.transparent,
              ],
            ),
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 1500.ms)
          .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), duration: 2000.ms),

      // Bottom-left circle
      Positioned(
        bottom: screenHeight * 0.1,
        left: -screenWidth * 0.15,
        child: Container(
          width: screenWidth * 0.5,
          height: screenWidth * 0.5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.white.withOpacity(0.06),
                Colors.white.withOpacity(0.01),
                Colors.transparent,
              ],
            ),
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 1500.ms, delay: 300.ms)
          .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), duration: 2000.ms),

      // Center-right small circle
      Positioned(
        top: screenHeight * 0.4,
        right: -screenWidth * 0.05,
        child: Container(
          width: screenWidth * 0.2,
          height: screenWidth * 0.2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.white.withOpacity(0.06),
                Colors.transparent,
              ],
            ),
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 1500.ms, delay: 600.ms),
    ];
  }
}
