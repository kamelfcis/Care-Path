import 'dart:ui';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/auth/forget_password/view_models/cubit/forget_password_cubit.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/glass_morphism_container.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: _ForgetPasswordBody(),
    );
  }
}

class _ForgetPasswordBody extends StatelessWidget {
  const _ForgetPasswordBody();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
      builder: (context, state) {
        return GradientBody(
          child: Stack(
            children: [
              // Floating circles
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
                        // Top bar
                        _buildTopBar(context, screenWidth, isSmallScreen),

                        SizedBox(
                          height: isSmallScreen
                              ? screenHeight * 0.04
                              : screenHeight * 0.06,
                        ),

                        // Animated content based on state
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.1),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: state is ForgetPasswordSuccess
                              ? _SuccessView(
                                  key: const ValueKey('success'),
                                  screenHeight: screenHeight,
                                  screenWidth: screenWidth,
                                  isSmallScreen: isSmallScreen,
                                  email: context
                                      .read<ForgetPasswordCubit>()
                                      .emailController
                                      .text,
                                )
                              : _EmailInputView(
                                  key: const ValueKey('input'),
                                  screenHeight: screenHeight,
                                  screenWidth: screenWidth,
                                  isSmallScreen: isSmallScreen,
                                  state: state,
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTopBar(
      BuildContext context, double screenWidth, bool isSmallScreen) {
    return Row(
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lock_reset_rounded,
                color: Colors.white.withOpacity(0.8),
                size: 14,
              ),
              const SizedBox(width: 6),
              Text(
                "Account Recovery",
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
    );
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
        bottom: screenHeight * 0.15,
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
    ];
  }
}

// ===== Email Input View =====
class _EmailInputView extends StatelessWidget {
  const _EmailInputView({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
    required this.isSmallScreen,
    required this.state,
  });

  final double screenHeight;
  final double screenWidth;
  final bool isSmallScreen;
  final ForgetPasswordState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Icon Card
        _buildIconHeader(),

        SizedBox(height: isSmallScreen ? screenHeight * 0.025 : screenHeight * 0.035),

        // Title Section
        _buildTitleSection(),

        SizedBox(height: isSmallScreen ? screenHeight * 0.03 : screenHeight * 0.04),

        // Form Card
        _buildFormCard(context),

        SizedBox(height: isSmallScreen ? screenHeight * 0.03 : screenHeight * 0.04),

        // Send Button
        _buildSendButton(context),

        SizedBox(height: screenHeight * 0.02),

        // Back to sign in
        _buildBackToSignIn(context),
      ],
    );
  }

  Widget _buildIconHeader() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: isSmallScreen ? 80 : 100,
          height: isSmallScreen ? 80 : 100,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.15),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(
            Icons.lock_outline_rounded,
            size: isSmallScreen ? 36 : 44,
            color: Colors.white.withOpacity(0.9),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 700.ms, delay: 200.ms)
        .scale(
          begin: const Offset(0.4, 0.4),
          end: const Offset(1, 1),
          duration: 800.ms,
          delay: 200.ms,
          curve: Curves.elasticOut,
        )
        .shimmer(
          delay: 1200.ms,
          duration: 1500.ms,
          color: Colors.white.withOpacity(0.2),
        );
  }

  Widget _buildTitleSection() {
    return Column(
      children: [
        Text(
          "Forgot Password?",
          style: AppTextStyles.title24WhiteBold.copyWith(
            fontSize: isSmallScreen ? 24 : 28,
            letterSpacing: 0.5,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 400.ms)
            .moveY(begin: 20, end: 0),
        SizedBox(height: screenHeight * 0.012),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
          child: Text(
            "Don't worry! Enter your email address and we'll send you a link to reset your password.",
            textAlign: TextAlign.center,
            style: AppTextStyles.title16White70.copyWith(
              fontSize: isSmallScreen ? 13 : 15,
              height: 1.5,
              letterSpacing: 0.2,
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 550.ms)
            .moveY(begin: 15, end: 0),
      ],
    );
  }

  Widget _buildFormCard(BuildContext context) {
    final cubit = context.read<ForgetPasswordCubit>();

    return GlassMorphismContainer(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.05,
        vertical: isSmallScreen ? screenHeight * 0.025 : screenHeight * 0.035,
      ),
      borderRadius: 24,
      child: Form(
        key: cubit.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section label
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
                  "Email Verification",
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
                .fadeIn(duration: 500.ms, delay: 600.ms)
                .moveX(begin: -15, end: 0),

            SizedBox(height: isSmallScreen ? screenHeight * 0.02 : screenHeight * 0.025),

            // Email field
            CustomTextFormFieldWithTitle(
              title: "Email Address",
              hintText: "Enter your registered email",
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              controller: cubit.emailController,
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 750.ms)
                .moveX(begin: -25, end: 0)
                .scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                ),

            // Error message
            if (state is ForgetPasswordFailure) ...[
              SizedBox(height: screenHeight * 0.015),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.red.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      color: Colors.red.shade300,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        (state as ForgetPasswordFailure).message,
                        style: TextStyle(
                          color: Colors.red.shade200,
                          fontSize: isSmallScreen ? 12 : 13,
                        ),
                      ),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .shakeX(hz: 3, amount: 4, duration: 400.ms),
            ],

            SizedBox(height: screenHeight * 0.01),

            // Info tip
            Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 14,
                  color: Colors.white.withOpacity(0.5),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    "We'll send a password reset link to this email",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontSize: isSmallScreen ? 11 : 12,
                    ),
                  ),
                ),
              ],
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 900.ms),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 700.ms, delay: 400.ms, curve: Curves.easeOut)
        .moveY(begin: 50, end: 0, duration: 700.ms, delay: 400.ms, curve: Curves.easeOutCubic)
        .scale(begin: const Offset(0.92, 0.92), end: const Offset(1, 1));
  }

  Widget _buildSendButton(BuildContext context) {
    if (state is ForgetPasswordLoading) {
      return Container(
        width: 56,
        height: 56,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.15),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: const CircularProgressIndicator(
          color: Colors.white,
          strokeWidth: 2.5,
        ),
      )
          .animate(onPlay: (controller) => controller.repeat())
          .shimmer(duration: 1500.ms, color: Colors.white.withOpacity(0.3));
    }

    return CustomElevatedButtonWithIcon(
      title: "Send Reset Link",
      icon: Icons.send_rounded,
      onPressed: () {
        context.read<ForgetPasswordCubit>().resetPassword();
      },
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 1000.ms, curve: Curves.easeOut)
        .moveY(begin: 30, end: 0, duration: 600.ms, delay: 1000.ms)
        .scale(
          begin: const Offset(0.85, 0.85),
          end: const Offset(1, 1),
          duration: 700.ms,
          delay: 1000.ms,
          curve: Curves.elasticOut,
        )
        .shimmer(
          delay: 1700.ms,
          duration: 1500.ms,
          color: Colors.white.withOpacity(0.25),
        );
  }

  Widget _buildBackToSignIn(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.popScreen();
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.arrow_back_rounded,
            color: Colors.white.withOpacity(0.7),
            size: 16,
          ),
          const SizedBox(width: 6),
          Text(
            "Back to Sign In",
            style: AppTextStyles.title16White500.copyWith(
              fontSize: isSmallScreen ? 13 : 14,
              decoration: TextDecoration.underline,
              decorationColor: Colors.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms, delay: 1100.ms);
  }
}

// ===== Success View =====
class _SuccessView extends StatelessWidget {
  const _SuccessView({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
    required this.isSmallScreen,
    required this.email,
  });

  final double screenHeight;
  final double screenWidth;
  final bool isSmallScreen;
  final String email;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: screenHeight * 0.02),

        // Success icon with animation
        _buildSuccessIcon(),

        SizedBox(height: isSmallScreen ? screenHeight * 0.03 : screenHeight * 0.04),

        // Success title
        Text(
          "Check Your Email",
          style: AppTextStyles.title24WhiteBold.copyWith(
            fontSize: isSmallScreen ? 24 : 28,
            letterSpacing: 0.5,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 600.ms)
            .moveY(begin: 20, end: 0),

        SizedBox(height: screenHeight * 0.015),

        // Success description
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: Text(
            "We've sent a password reset link to",
            textAlign: TextAlign.center,
            style: AppTextStyles.title16White70.copyWith(
              fontSize: isSmallScreen ? 14 : 15,
              height: 1.5,
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 800.ms)
            .moveY(begin: 10, end: 0),

        SizedBox(height: screenHeight * 0.008),

        // Email badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.25)),
          ),
          child: Text(
            email,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmallScreen ? 14 : 15,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 1000.ms)
            .scale(
              begin: const Offset(0.8, 0.8),
              end: const Offset(1, 1),
              curve: Curves.elasticOut,
            ),

        SizedBox(height: isSmallScreen ? screenHeight * 0.03 : screenHeight * 0.04),

        // Instructions card
        _buildInstructionsCard(context),

        SizedBox(height: isSmallScreen ? screenHeight * 0.03 : screenHeight * 0.04),

        // Resend button
        _buildResendButton(context),

        SizedBox(height: screenHeight * 0.02),

        // Back to sign in
        GestureDetector(
          onTap: () {
            context.popScreen();
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.arrow_back_rounded,
                color: Colors.white.withOpacity(0.7),
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                "Back to Sign In",
                style: AppTextStyles.title16White500.copyWith(
                  fontSize: isSmallScreen ? 13 : 14,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.white.withOpacity(0.5),
                ),
              ),
            ],
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: 1600.ms),
      ],
    );
  }

  Widget _buildSuccessIcon() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer ring pulse
        Container(
          width: isSmallScreen ? 110 : 130,
          height: isSmallScreen ? 110 : 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
              width: 2,
            ),
          ),
        )
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .scale(
              begin: const Offset(0.9, 0.9),
              end: const Offset(1.1, 1.1),
              duration: 2000.ms,
              curve: Curves.easeInOut,
            )
            .fadeIn(duration: 800.ms, delay: 200.ms),

        // Inner circle
        ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              width: isSmallScreen ? 85 : 100,
              height: isSmallScreen ? 85 : 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.green.withOpacity(0.3),
                    Colors.green.withOpacity(0.15),
                  ],
                ),
                border: Border.all(
                  color: Colors.green.withOpacity(0.4),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.2),
                    blurRadius: 25,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Icon(
                Icons.mark_email_read_rounded,
                size: isSmallScreen ? 36 : 44,
                color: Colors.white,
              ),
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 200.ms)
            .scale(
              begin: const Offset(0.3, 0.3),
              end: const Offset(1, 1),
              duration: 800.ms,
              delay: 200.ms,
              curve: Curves.elasticOut,
            ),
      ],
    );
  }

  Widget _buildInstructionsCard(BuildContext context) {
    return GlassMorphismContainer(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.05,
        vertical: isSmallScreen ? screenHeight * 0.02 : screenHeight * 0.025,
      ),
      borderRadius: 20,
      child: Column(
        children: [
          _InstructionStep(
            number: "1",
            text: "Open your email inbox",
            icon: Icons.inbox_rounded,
            delay: 1100,
            isSmallScreen: isSmallScreen,
          ),
          SizedBox(height: screenHeight * 0.015),
          _InstructionStep(
            number: "2",
            text: "Click the reset password link",
            icon: Icons.link_rounded,
            delay: 1200,
            isSmallScreen: isSmallScreen,
          ),
          SizedBox(height: screenHeight * 0.015),
          _InstructionStep(
            number: "3",
            text: "Create a new secure password",
            icon: Icons.lock_open_rounded,
            delay: 1300,
            isSmallScreen: isSmallScreen,
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 700.ms, delay: 1000.ms, curve: Curves.easeOut)
        .moveY(begin: 40, end: 0, duration: 700.ms, delay: 1000.ms)
        .scale(begin: const Offset(0.92, 0.92), end: const Offset(1, 1));
  }

  Widget _buildResendButton(BuildContext context) {
    return _ResendButton(
      isSmallScreen: isSmallScreen,
      onResend: () {
        context.read<ForgetPasswordCubit>().resetPassword();
      },
    )
        .animate()
        .fadeIn(duration: 500.ms, delay: 1500.ms);
  }
}

// ===== Instruction Step =====
class _InstructionStep extends StatelessWidget {
  const _InstructionStep({
    required this.number,
    required this.text,
    required this.icon,
    required this.delay,
    required this.isSmallScreen,
  });

  final String number;
  final String text;
  final IconData icon;
  final int delay;
  final bool isSmallScreen;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: isSmallScreen ? 30 : 34,
          height: isSmallScreen ? 30 : 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.15),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
            ),
          ),
          child: Center(
            child: Text(
              number,
              style: TextStyle(
                color: Colors.white,
                fontSize: isSmallScreen ? 12 : 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        SizedBox(width: isSmallScreen ? 10 : 14),
        Icon(
          icon,
          color: Colors.white.withOpacity(0.7),
          size: isSmallScreen ? 18 : 20,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white.withOpacity(0.85),
              fontSize: isSmallScreen ? 13 : 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(duration: 500.ms, delay: delay.ms)
        .moveX(begin: -20, end: 0, duration: 500.ms, delay: delay.ms);
  }
}

// ===== Resend Button with Cooldown =====
class _ResendButton extends StatefulWidget {
  const _ResendButton({
    required this.isSmallScreen,
    required this.onResend,
  });

  final bool isSmallScreen;
  final VoidCallback onResend;

  @override
  State<_ResendButton> createState() => _ResendButtonState();
}

class _ResendButtonState extends State<_ResendButton>
    with SingleTickerProviderStateMixin {
  int _cooldown = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startCooldown();
  }

  void _startCooldown() {
    _canResend = false;
    _cooldown = 60;
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        _cooldown--;
      });
      if (_cooldown <= 0) {
        setState(() {
          _canResend = true;
        });
        return false;
      }
      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _canResend
          ? () {
              widget.onResend();
              _startCooldown();
            }
          : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
          horizontal: widget.isSmallScreen ? 16 : 20,
          vertical: widget.isSmallScreen ? 10 : 12,
        ),
        decoration: BoxDecoration(
          color: _canResend
              ? Colors.white.withOpacity(0.15)
              : Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _canResend
                ? Colors.white.withOpacity(0.3)
                : Colors.white.withOpacity(0.15),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _canResend ? Icons.refresh_rounded : Icons.timer_outlined,
              color: _canResend
                  ? Colors.white.withOpacity(0.9)
                  : Colors.white.withOpacity(0.5),
              size: widget.isSmallScreen ? 16 : 18,
            ),
            const SizedBox(width: 8),
            Text(
              _canResend
                  ? "Resend Email"
                  : "Resend in ${_cooldown}s",
              style: TextStyle(
                color: _canResend
                    ? Colors.white.withOpacity(0.9)
                    : Colors.white.withOpacity(0.5),
                fontSize: widget.isSmallScreen ? 13 : 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}






