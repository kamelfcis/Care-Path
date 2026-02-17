import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevated_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/clipped_header.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/continue_as_guest_button.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/glass_morphism_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SignOrGuestScreenBody extends StatelessWidget {
  const SignOrGuestScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    final isLargeScreen = screenHeight > 900;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Responsive calculations
          final headerHeight = isSmallScreen ? 0.45 : (isLargeScreen ? 0.5 : 0.48);
          final horizontalPadding = screenWidth * 0.05;
          final verticalPadding = isSmallScreen ? screenHeight * 0.015 : screenHeight * 0.02;
          final buttonWidth = screenWidth * 0.75;
          final titleFontSize = isSmallScreen ? 18.0 : (isLargeScreen ? 22.0 : 20.0);
          final subtitleFontSize = isSmallScreen ? 12.0 : 14.0;

          return Column(
            children: [
              ClippedHeader(heightFactor: headerHeight)
                  .animate()
                  .fadeIn(duration: 800.ms, curve: Curves.easeOut)
                  .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: verticalPadding,
                    ),
                    child: GlassMorphismContainer(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: isSmallScreen 
                            ? screenHeight * 0.03 
                            : screenHeight * 0.04,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Title with animation
                          Text(
                            "Welcome to Ovarian Cancer and Breast Diagnose Detection",
                            textAlign: TextAlign.center,
                            style: AppTextStyles.title24PrimaryColorBold.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: titleFontSize,
                            ),
                          )
                              .animate()
                              .fadeIn(duration: 600.ms, delay: 200.ms, curve: Curves.easeOut)
                              .moveY(begin: 20, end: 0, duration: 600.ms, delay: 200.ms)
                              .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
                          
                          SizedBox(height: screenHeight * 0.015),
                          
                          // Subtitle with animation
                          Text(
                            "Your Health, Our Priority",
                            textAlign: TextAlign.center,
                            style: AppTextStyles.title16White70.copyWith(
                              fontSize: subtitleFontSize,
                              letterSpacing: 0.5,
                            ),
                          )
                              .animate()
                              .fadeIn(duration: 600.ms, delay: 400.ms, curve: Curves.easeOut)
                              .moveY(begin: 15, end: 0, duration: 600.ms, delay: 400.ms),
                          
                          SizedBox(height: isSmallScreen 
                              ? screenHeight * 0.035 
                              : screenHeight * 0.045),
                          
                          // Sign In Button with animation
                          CustomElevatedButton(
                            name: 'Sign In',
                            onPressed: () {
                              context.pushScreen(RouteNames.signInScreen);
                            },
                            width: buttonWidth,
                            hPadding: screenWidth * 0.03,
                          )
                              .animate()
                              .fadeIn(duration: 600.ms, delay: 600.ms, curve: Curves.easeOut)
                              .moveX(begin: -30, end: 0, duration: 600.ms, delay: 600.ms)
                              .scale(
                                begin: const Offset(0.8, 0.8),
                                end: const Offset(1, 1),
                                duration: 600.ms,
                                delay: 600.ms,
                                curve: Curves.elasticOut,
                              ),
                          
                          SizedBox(height: screenHeight * 0.018),
                          
                          // Sign Up Button with animation
                          CustomElevatedButton(
                            name: 'Sign Up',
                            onPressed: () {
                              context.pushScreen(RouteNames.signUpScreen);
                            },
                            width: buttonWidth,
                            hPadding: screenWidth * 0.03,
                          )
                              .animate()
                              .fadeIn(duration: 600.ms, delay: 800.ms, curve: Curves.easeOut)
                              .moveX(begin: 30, end: 0, duration: 600.ms, delay: 800.ms)
                              .scale(
                                begin: const Offset(0.8, 0.8),
                                end: const Offset(1, 1),
                                duration: 600.ms,
                                delay: 800.ms,
                                curve: Curves.elasticOut,
                              ),
                          
                          SizedBox(height: screenHeight * 0.025),
                          
                          // Continue as Guest with animation
                          ContinueAsGuestButton()
                              .animate()
                              .fadeIn(duration: 600.ms, delay: 1000.ms, curve: Curves.easeOut)
                              .moveY(begin: 15, end: 0, duration: 600.ms, delay: 1000.ms)
                              .shimmer(
                                delay: 1200.ms,
                                duration: 1000.ms,
                                color: Colors.white.withOpacity(0.3),
                              ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 800.ms, delay: 100.ms, curve: Curves.easeOut)
                        .moveY(
                          begin: 50,
                          end: 0,
                          duration: 800.ms,
                          delay: 100.ms,
                          curve: Curves.easeOutCubic,
                        )
                        .scale(
                          begin: const Offset(0.95, 0.95),
                          end: const Offset(1, 1),
                          duration: 800.ms,
                          delay: 100.ms,
                        ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

