import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/widgets/forget_password.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/glass_morphism_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    var cubit = context.read<SignInCubit>();

    return GlassMorphismContainer(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.05,
        vertical: isSmallScreen ? screenHeight * 0.02 : screenHeight * 0.03,
      ),
      borderRadius: 24,
      child: Form(
        key: cubit.formKey,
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
                  "Account Details",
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
                .fadeIn(duration: 500.ms, delay: 500.ms)
                .moveX(begin: -15, end: 0),

            SizedBox(height: isSmallScreen ? screenHeight * 0.015 : screenHeight * 0.02),

            // Email Field
            CustomTextFormFieldWithTitle(
              title: "Email Address",
              hintText: "doctor@hospital.com",
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              controller: cubit.emailController,
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 650.ms)
                .moveX(begin: -25, end: 0, duration: 500.ms, delay: 650.ms)
                .scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                  duration: 500.ms,
                  delay: 650.ms,
                ),

            SizedBox(height: isSmallScreen ? screenHeight * 0.012 : screenHeight * 0.018),

            // Password Field
            CustomTextFormFieldWithTitle(
              title: "Password",
              hintText: "Enter your password",
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              controller: cubit.passwordController,
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 800.ms)
                .moveX(begin: -25, end: 0, duration: 500.ms, delay: 800.ms)
                .scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                  duration: 500.ms,
                  delay: 800.ms,
                ),

            SizedBox(height: isSmallScreen ? screenHeight * 0.008 : screenHeight * 0.012),

            // Forget Password
            ForgetPassword()
                .animate()
                .fadeIn(duration: 500.ms, delay: 950.ms)
                .moveX(begin: 15, end: 0, duration: 400.ms, delay: 950.ms),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 700.ms, delay: 300.ms, curve: Curves.easeOut)
        .moveY(begin: 50, end: 0, duration: 700.ms, delay: 300.ms, curve: Curves.easeOutCubic)
        .scale(begin: const Offset(0.92, 0.92), end: const Offset(1, 1));
  }
}
