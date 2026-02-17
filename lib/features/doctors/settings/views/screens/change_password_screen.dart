import 'dart:ui';

import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/auth/sign_in_with_password.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/auth/update_password.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _changePassword() async {
    if (!_formKey.currentState!.validate()) return;

    if (_newPasswordController.text != _confirmPasswordController.text) {
      CustomQuickAlert.error(
        animationType: CustomQuickAlertAnimationType.scale,
        title: "Error",
        message: "New passwords do not match.",
      );
      return;
    }

    if (_newPasswordController.text.length < 6) {
      CustomQuickAlert.error(
        animationType: CustomQuickAlertAnimationType.scale,
        title: "Error",
        message: "Password must be at least 6 characters.",
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Verify current password by re-authenticating
      final email = getIt<SupabaseClient>().auth.currentUser?.email ?? '';
      await signInWithPassword(
        email: email,
        password: _currentPasswordController.text,
      );

      // Update password
      await updatePassword(_newPasswordController.text);

      setState(() => _isLoading = false);

      _currentPasswordController.clear();
      _newPasswordController.clear();
      _confirmPasswordController.clear();

      CustomQuickAlert.success(
        animationType: CustomQuickAlertAnimationType.scale,
        title: "Success",
        message: "Password changed successfully!",
      );

      if (mounted) {
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) context.popScreen();
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
      CustomQuickAlert.error(
        animationType: CustomQuickAlertAnimationType.scale,
        title: "Error",
        message: "Current password is incorrect.",
      );
    }
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBody(
        child: SafeArea(
          child: Column(
            children: [
              // App bar
              _buildAppBar(screenWidth, isSmallScreen),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Lock icon
                        Container(
                          padding: EdgeInsets.all(isSmallScreen ? 20 : 28),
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
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.lock_rounded,
                            color: Colors.white,
                            size: isSmallScreen ? 36 : 44,
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 600.ms)
                            .scale(
                              begin: const Offset(0.6, 0.6),
                              end: const Offset(1, 1),
                              duration: 800.ms,
                              curve: Curves.elasticOut,
                            ),

                        SizedBox(height: screenHeight * 0.015),
                        Text(
                          "Change Password",
                          style: AppTextStyles.title24WhiteBold,
                        )
                            .animate()
                            .fadeIn(duration: 500.ms, delay: 200.ms),
                        SizedBox(height: 4),
                        Text(
                          "Enter your current password and choose a new one",
                          style: AppTextStyles.title14White70,
                          textAlign: TextAlign.center,
                        )
                            .animate()
                            .fadeIn(duration: 500.ms, delay: 300.ms),

                        SizedBox(height: screenHeight * 0.03),

                        // Password fields
                        ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                            child: FrostedGlassContainer(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(
                                            isSmallScreen ? 6 : 8),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.15),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                            color:
                                                Colors.white.withOpacity(0.2),
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.security_rounded,
                                          color: Colors.white.withOpacity(0.9),
                                          size: isSmallScreen ? 16 : 18,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        "Password Settings",
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.9),
                                          fontSize: isSmallScreen ? 14 : 16,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.015),
                                  Container(
                                    height: 1,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.white.withOpacity(0.3),
                                          Colors.white.withOpacity(0.05),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: screenHeight * 0.02),
                                  CustomTextFormFieldWithTitle(
                                    title: "Current Password",
                                    hintText: "Enter current password",
                                    prefixIcon: Icons.lock_outline_rounded,
                                    isPassword: true,
                                    controller: _currentPasswordController,
                                  )
                                      .animate()
                                      .fadeIn(
                                          duration: 500.ms, delay: 400.ms)
                                      .moveX(begin: -20, end: 0),
                                  SizedBox(height: screenHeight * 0.016),
                                  CustomTextFormFieldWithTitle(
                                    title: "New Password",
                                    hintText: "Enter new password",
                                    prefixIcon: Icons.lock_rounded,
                                    isPassword: true,
                                    controller: _newPasswordController,
                                  )
                                      .animate()
                                      .fadeIn(
                                          duration: 500.ms, delay: 500.ms)
                                      .moveX(begin: -20, end: 0),
                                  SizedBox(height: screenHeight * 0.016),
                                  CustomTextFormFieldWithTitle(
                                    title: "Confirm New Password",
                                    hintText: "Re-enter new password",
                                    prefixIcon: Icons.lock_rounded,
                                    isPassword: true,
                                    controller: _confirmPasswordController,
                                  )
                                      .animate()
                                      .fadeIn(
                                          duration: 500.ms, delay: 600.ms)
                                      .moveX(begin: -20, end: 0),
                                ],
                              ),
                            ),
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 600.ms, delay: 350.ms)
                            .moveY(begin: 30, end: 0),

                        SizedBox(height: screenHeight * 0.015),

                        // Password tips
                        FrostedGlassContainer(
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                color: Colors.amber.shade200,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  "Password must be at least 6 characters long. Use a mix of letters, numbers, and symbols for a strong password.",
                                  style: AppTextStyles.title12White70.copyWith(
                                    color: Colors.white.withOpacity(0.6),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 500.ms, delay: 700.ms)
                            .moveY(begin: 20, end: 0),

                        SizedBox(height: screenHeight * 0.03),

                        // Save button
                        _isLoading
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : CustomElevatedButtonWithIcon(
                                title: "Update Password",
                                icon: Icons.check_rounded,
                                onPressed: _changePassword,
                              )
                                  .animate()
                                  .fadeIn(duration: 600.ms, delay: 800.ms)
                                  .moveY(begin: 30, end: 0)
                                  .scale(
                                    begin: const Offset(0.9, 0.9),
                                    end: const Offset(1, 1),
                                    curve: Curves.elasticOut,
                                    duration: 700.ms,
                                    delay: 800.ms,
                                  ),

                        SizedBox(height: screenHeight * 0.03),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(double screenWidth, bool isSmallScreen) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: 8,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.popScreen(),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: isSmallScreen ? 18 : 20,
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.03),
          Text("Change Password", style: AppTextStyles.title20WhiteBold),
          const Spacer(),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms)
        .moveY(begin: -20, end: 0);
  }
}





