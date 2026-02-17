import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/glass_morphism_container.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_up/view_models/cubit/sign_up_cubit.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:ui';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: SignUpScreenBody(),
    );
  }
}

class SignUpScreenBody extends StatelessWidget {
  const SignUpScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    final cubit = context.read<SignUpCubit>();

    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          CustomQuickAlert.success(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Account Created!",
            message:
                "Your account has been created successfully. Please check your email to verify your account.",
          );
          context.pushReplacementScreen(RouteNames.signInScreen);
        }
        if (state is SignUpFailure) {
          CustomQuickAlert.error(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Sign Up Failed",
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
                  child: Form(
                    key: cubit.formKey,
                    child: Column(
                      children: [
                        // Top bar: Back + Badge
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
                                    Icons.person_add_alt_1_rounded,
                                    color: Colors.white.withOpacity(0.8),
                                    size: 14,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "New Account",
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

                        SizedBox(
                          height: isSmallScreen
                              ? screenHeight * 0.015
                              : screenHeight * 0.025,
                        ),

                        // ===== Header Card with Glass Morphism =====
                        _buildHeader(screenHeight, screenWidth, isSmallScreen),

                        SizedBox(
                          height: isSmallScreen
                              ? screenHeight * 0.02
                              : screenHeight * 0.03,
                        ),

                        // ===== Form Section =====
                        _buildFormSection(
                            context, screenHeight, screenWidth, isSmallScreen, cubit),

                        SizedBox(
                          height: isSmallScreen
                              ? screenHeight * 0.025
                              : screenHeight * 0.03,
                        ),

                        // ===== Create Account Button =====
                        BlocBuilder<SignUpCubit, SignUpState>(
                          buildWhen: (previous, current) =>
                              current is SignUpLoading ||
                              previous is SignUpLoading,
                          builder: (context, state) {
                            if (state is SignUpLoading) {
                              return const CircularProgressIndicator(
                                color: Colors.white,
                              )
                                  .animate(
                                      onPlay: (controller) =>
                                          controller.repeat())
                                  .scaleXY(
                                      end: 1.1,
                                      duration: 600.ms,
                                      curve: Curves.easeInOut)
                                  .then()
                                  .scaleXY(
                                      end: 1.0,
                                      duration: 600.ms,
                                      curve: Curves.easeInOut);
                            }
                            return CustomElevatedButtonWithIcon(
                              title: "Create Account",
                              icon: Icons.arrow_forward_rounded,
                              onPressed: () {
                                cubit.signUp();
                              },
                            )
                                .animate()
                                .fadeIn(
                                  duration: 600.ms,
                                  delay: 1200.ms,
                                  curve: Curves.easeOut,
                                )
                                .moveY(
                                    begin: 30,
                                    end: 0,
                                    duration: 600.ms,
                                    delay: 1200.ms)
                                .scale(
                                  begin: const Offset(0.85, 0.85),
                                  end: const Offset(1, 1),
                                  duration: 700.ms,
                                  delay: 1200.ms,
                                  curve: Curves.elasticOut,
                                )
                                .shimmer(
                                  delay: 1900.ms,
                                  duration: 1500.ms,
                                  color: Colors.white.withOpacity(0.25),
                                );
                          },
                        ),

                        SizedBox(
                            height: isSmallScreen
                                ? screenHeight * 0.012
                                : screenHeight * 0.018),

                        // Divider
                        _buildDividerOr(screenWidth, isSmallScreen),

                        SizedBox(
                            height: isSmallScreen
                                ? screenHeight * 0.012
                                : screenHeight * 0.018),

                        // ===== Footer =====
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account? ",
                              style: AppTextStyles.title16White70.copyWith(
                                fontSize: isSmallScreen ? 13 : 14,
                              ),
                            )
                                .animate()
                                .fadeIn(duration: 500.ms, delay: 1300.ms),
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                context.pushReplacementScreen(
                                    RouteNames.signInScreen);
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 8,
                                ),
                                child: Text(
                                  "Sign In",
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
                        ),

                        SizedBox(height: screenHeight * 0.02),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
      double screenHeight, double screenWidth, bool isSmallScreen) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.06,
            vertical:
                isSmallScreen ? screenHeight * 0.02 : screenHeight * 0.025,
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
              // Animated logo
              Container(
                padding: EdgeInsets.all(isSmallScreen ? 10 : 14),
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
                  height: isSmallScreen
                      ? screenHeight * 0.045
                      : screenHeight * 0.06,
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

              SizedBox(
                height: isSmallScreen
                    ? screenHeight * 0.01
                    : screenHeight * 0.015,
              ),

              // Title
              Text(
                "Create Account",
                style: AppTextStyles.title24WhiteBold.copyWith(
                  fontSize: isSmallScreen ? 20 : 24,
                  letterSpacing: 0.5,
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 400.ms, curve: Curves.easeOut)
                  .moveY(begin: 15, end: 0, duration: 600.ms, delay: 400.ms),

              SizedBox(height: screenHeight * 0.005),

              // Subtitle
              Text(
                "Join Care Path AI today",
                style: AppTextStyles.title16White70.copyWith(
                  fontSize: isSmallScreen ? 13 : 15,
                  letterSpacing: 0.3,
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 550.ms, curve: Curves.easeOut)
                  .moveY(begin: 10, end: 0, duration: 600.ms, delay: 550.ms),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, curve: Curves.easeOut)
        .moveY(
          begin: -40,
          end: 0,
          duration: 700.ms,
          curve: Curves.easeOutCubic,
        )
        .scale(
          begin: const Offset(0.92, 0.92),
          end: const Offset(1, 1),
        );
  }

  Widget _buildFormSection(BuildContext context, double screenHeight,
      double screenWidth, bool isSmallScreen, SignUpCubit cubit) {
    return GlassMorphismContainer(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.05,
        vertical: isSmallScreen ? screenHeight * 0.02 : screenHeight * 0.025,
      ),
      borderRadius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section title
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "Personal Information",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: isSmallScreen ? 14 : 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: 450.ms)
              .moveX(begin: -15, end: 0),

          SizedBox(
            height: isSmallScreen ? screenHeight * 0.012 : screenHeight * 0.018,
          ),

          // Full Name
          CustomTextFormFieldWithTitle(
            title: "Full Name",
            hintText: "Dr. John Doe",
            prefixIcon: Icons.person_outline,
            controller: cubit.nameController,
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: 550.ms)
              .moveX(begin: -25, end: 0)
              .scale(
                  begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),

          SizedBox(height: screenHeight * 0.012),

          // Email
          CustomTextFormFieldWithTitle(
            title: "Email Address",
            hintText: "doctor@hospital.com",
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            controller: cubit.emailController,
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: 650.ms)
              .moveX(begin: -25, end: 0)
              .scale(
                  begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),

          SizedBox(height: screenHeight * 0.012),

          // Hospital
          CustomTextFormFieldWithTitle(
            title: "Hospital / Organization",
            hintText: "City General Hospital",
            prefixIcon: Icons.local_hospital_outlined,
            controller: cubit.hospitalController,
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: 750.ms)
              .moveX(begin: -25, end: 0)
              .scale(
                  begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),

          SizedBox(height: screenHeight * 0.012),

          // Password
          CustomTextFormFieldWithTitle(
            title: "Password",
            hintText: "Create a password",
            prefixIcon: Icons.lock_outline,
            isPassword: true,
            controller: cubit.passwordController,
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: 850.ms)
              .moveX(begin: -25, end: 0)
              .scale(
                  begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),

          SizedBox(height: screenHeight * 0.012),

          // Confirm Password
          CustomTextFormFieldWithTitle(
            title: "Confirm Password",
            hintText: "Confirm your password",
            prefixIcon: Icons.lock_reset_outlined,
            isPassword: true,
            controller: cubit.confirmPasswordController,
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: 950.ms)
              .moveX(begin: -25, end: 0)
              .scale(
                  begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),

          SizedBox(height: screenHeight * 0.015),

          // Checkbox + Terms
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _AnimatedCheckbox(
                onChanged: (value) {
                  cubit.toggleTerms(value);
                },
              ),
              const SizedBox(width: 4),
              Expanded(child: TermsAndPrivacyText()),
            ],
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: 1050.ms)
              .moveY(begin: 10, end: 0),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 700.ms, delay: 250.ms, curve: Curves.easeOut)
        .moveY(
          begin: 50,
          end: 0,
          duration: 700.ms,
          delay: 250.ms,
          curve: Curves.easeOutCubic,
        )
        .scale(
          begin: const Offset(0.92, 0.92),
          end: const Offset(1, 1),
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
    ).animate().fadeIn(duration: 500.ms, delay: 1250.ms);
  }

  List<Widget> _buildFloatingCircles(double screenWidth, double screenHeight) {
    return [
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
          .scale(
            begin: const Offset(0.8, 0.8),
            end: const Offset(1, 1),
            duration: 2000.ms,
          ),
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
          .scale(
            begin: const Offset(0.8, 0.8),
            end: const Offset(1, 1),
            duration: 2000.ms,
          ),
      Positioned(
        top: screenHeight * 0.45,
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

// ===== Animated Checkbox =====
class _AnimatedCheckbox extends StatefulWidget {
  final Function(bool) onChanged;

  const _AnimatedCheckbox({required this.onChanged});

  @override
  State<_AnimatedCheckbox> createState() => _AnimatedCheckboxState();
}

class _AnimatedCheckboxState extends State<_AnimatedCheckbox>
    with SingleTickerProviderStateMixin {
  bool _isChecked = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isChecked = !_isChecked;
        });
        widget.onChanged(_isChecked);
        _controller.forward(from: 0);
      },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: _isChecked
                    ? Colors.white.withOpacity(0.9)
                    : Colors.white.withOpacity(0.15),
                border: Border.all(
                  color: _isChecked
                      ? Colors.white
                      : Colors.white.withOpacity(0.5),
                  width: 1.5,
                ),
              ),
              child: _isChecked
                  ? const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: Color(0xFF1B3992),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}

// ===== Terms and Privacy Widget =====
class TermsAndPrivacyText extends StatelessWidget {
  const TermsAndPrivacyText({super.key});

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.height < 700;

    return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        style: AppTextStyles.title16White70.copyWith(
          fontSize: isSmallScreen ? 12 : 13,
        ),
        children: [
          const TextSpan(text: "I agree to the "),
          TextSpan(
            text: "Terms & Conditions",
            style: AppTextStyles.title16White500.copyWith(
              decoration: TextDecoration.underline,
              decorationColor: Colors.white.withOpacity(0.7),
              fontSize: isSmallScreen ? 12 : 13,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // TODO: Navigate to Terms screen
              },
          ),
          const TextSpan(text: " and "),
          TextSpan(
            text: "Privacy Policy",
            style: AppTextStyles.title16White500.copyWith(
              decoration: TextDecoration.underline,
              decorationColor: Colors.white.withOpacity(0.7),
              fontSize: isSmallScreen ? 12 : 13,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // TODO: Navigate to Privacy Policy screen
              },
          ),
        ],
      ),
    );
  }
}
