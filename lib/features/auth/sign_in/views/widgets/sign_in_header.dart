import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:ui';

class SignInHeader extends StatelessWidget {
  const SignInHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.06,
            vertical: isSmallScreen ? screenHeight * 0.025 : screenHeight * 0.035,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.22),
                Colors.white.withOpacity(0.08),
              ],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 25,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            children: [
              // Animated Logo
              Container(
                padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.25),
                      Colors.white.withOpacity(0.1),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.15),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Image.asset(
                  AppImages.logoWithoutBackgroundImage,
                  height: isSmallScreen ? screenHeight * 0.06 : screenHeight * 0.08,
                  fit: BoxFit.contain,
                ),
              )
                  .animate()
                  .fadeIn(duration: 700.ms, delay: 200.ms, curve: Curves.easeOut)
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    duration: 800.ms,
                    delay: 200.ms,
                    curve: Curves.elasticOut,
                  ),

              SizedBox(height: isSmallScreen ? screenHeight * 0.015 : screenHeight * 0.02),

              // Welcome Back Title
              Text(
                "Welcome Back",
                style: AppTextStyles.title24WhiteBold.copyWith(
                  fontSize: isSmallScreen ? 22 : 26,
                  letterSpacing: 0.5,
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 400.ms, curve: Curves.easeOut)
                  .moveY(begin: 15, end: 0, duration: 600.ms, delay: 400.ms),

              SizedBox(height: screenHeight * 0.006),

              // Subtitle
              Text(
                "Sign in to continue to Care Path AI",
                style: AppTextStyles.title16White70.copyWith(
                  fontSize: isSmallScreen ? 13 : 15,
                  letterSpacing: 0.3,
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 600.ms, curve: Curves.easeOut)
                  .moveY(begin: 10, end: 0, duration: 600.ms, delay: 600.ms),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, curve: Curves.easeOut)
        .moveY(begin: -40, end: 0, duration: 700.ms, curve: Curves.easeOutCubic)
        .scale(begin: const Offset(0.92, 0.92), end: const Offset(1, 1));
  }
}
