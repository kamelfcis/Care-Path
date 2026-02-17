import 'dart:ui';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/components/custom_circular_progress_indecator.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/add_patient/add_patient_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/add_patient_form_fields.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPatientModalBottomSheetBody extends StatelessWidget {
  const AddPatientModalBottomSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return BlocListener<AddPatientCubit, AddPatientState>(
      listener: (context, state) {
        if (state is AddPatientFailure) {
          CustomQuickAlert.error(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Error",
            message: state.errorMessage,
          );
        }
        if (state is AddPatientSuccess) {
          context.popScreen();
          CustomQuickAlert.success(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Success",
            message: "Patient added successfully",
          );
        }
        if (state is DateNotSelected) {
          CustomQuickAlert.info(
            animationType: CustomQuickAlertAnimationType.slideInDown,
            title: "Info",
            message: "Please select date of birth",
          );
        }
        if (state is EnterValidPhoneNumber) {
          CustomQuickAlert.info(
            animationType: CustomQuickAlertAnimationType.slideInDown,
            title: "Info",
            message: "Please enter a valid phone number",
          );
        }
      },
      child: GradientBody(
        child: DraggableScrollableSheet(
          expand: true,
          maxChildSize: 0.93,
          initialChildSize: 0.93,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Stack(
              children: [
                // ===== Floating decorative circles =====
                ..._buildFloatingCircles(screenWidth, screenHeight),

                // ===== Main content =====
                Padding(
                  padding: EdgeInsets.only(bottom: bottomInset),
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: isSmallScreen
                          ? screenHeight * 0.015
                          : screenHeight * 0.02,
                      left: screenWidth * 0.04,
                      right: screenWidth * 0.04,
                      bottom: isSmallScreen
                          ? screenHeight * 0.008
                          : screenHeight * 0.012,
                    ),
                    child: Column(
                      children: [
                        // ===== Drag Handle =====
                        Center(
                          child: Container(
                            width: screenWidth * 0.12,
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms)
                            .scaleX(
                                begin: 0.5,
                                end: 1,
                                duration: 500.ms,
                                curve: Curves.easeOut),

                        SizedBox(
                            height: isSmallScreen
                                ? screenHeight * 0.012
                                : screenHeight * 0.018),

                        // ===== Scrollable content: Header + Form + Button =====
                        Expanded(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Column(
                              children: [
                                // ===== Premium Header =====
                                _buildPremiumHeader(
                                    context, screenHeight, screenWidth, isSmallScreen),

                                SizedBox(
                                    height: isSmallScreen
                                        ? screenHeight * 0.015
                                        : screenHeight * 0.02),

                                // ===== Form Fields =====
                                AddPatientFormFields(),

                                SizedBox(
                                    height: isSmallScreen
                                        ? screenHeight * 0.015
                                        : screenHeight * 0.02),

                                // ===== Submit Button =====
                                BlocBuilder<AddPatientCubit, AddPatientState>(
                                  builder: (context, state) {
                                    if (state is AddPatientLoading) {
                                      return const CustomCircularProgresIndecator()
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
                                      title: "Add Patient",
                                      icon: Icons.person_add_alt_1_rounded,
                                      onPressed: () {
                                        context.read<AddPatientCubit>().addPatient();
                                      },
                                    )
                                        .animate()
                                        .fadeIn(
                                            duration: 600.ms,
                                            delay: 900.ms,
                                            curve: Curves.easeOut)
                                        .moveY(
                                            begin: 30,
                                            end: 0,
                                            duration: 600.ms,
                                            delay: 900.ms)
                                        .scale(
                                          begin: const Offset(0.85, 0.85),
                                          end: const Offset(1, 1),
                                          duration: 700.ms,
                                          delay: 900.ms,
                                          curve: Curves.elasticOut,
                                        )
                                        .shimmer(
                                          delay: 1600.ms,
                                          duration: 1500.ms,
                                          color: Colors.white.withOpacity(0.25),
                                        );
                                  },
                                ),

                                SizedBox(height: screenHeight * 0.03),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPremiumHeader(BuildContext context, double screenHeight,
      double screenWidth, bool isSmallScreen) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical:
                isSmallScreen ? screenHeight * 0.018 : screenHeight * 0.022,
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
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              // Back button
              CustomIconButton(
                icon: Icons.close_rounded,
                onPressed: () => context.popScreen(),
                iconSize: screenWidth * 0.055,
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: 100.ms)
                  .scale(
                      begin: const Offset(0.8, 0.8),
                      end: const Offset(1, 1)),

              SizedBox(width: screenWidth * 0.03),

              // Title section
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Add New Patient",
                      style: AppTextStyles.title20WhiteW500.copyWith(
                        fontSize: isSmallScreen ? 18 : 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.3,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 200.ms)
                        .moveX(begin: -10, end: 0),
                    SizedBox(height: screenHeight * 0.003),
                    Text(
                      "Fill in the patient details below",
                      style: AppTextStyles.title14White70.copyWith(
                        fontSize: isSmallScreen ? 12 : 13,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 350.ms)
                        .moveX(begin: -10, end: 0),
                  ],
                ),
              ),

              // Decorative icon
              Container(
                padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.2),
                      Colors.white.withOpacity(0.08),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.25),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.person_add_alt_1_rounded,
                  color: Colors.white.withOpacity(0.9),
                  size: isSmallScreen ? 20 : 24,
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 300.ms)
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    duration: 700.ms,
                    delay: 300.ms,
                    curve: Curves.elasticOut,
                  ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms, curve: Curves.easeOut)
        .moveY(
          begin: -25,
          end: 0,
          duration: 600.ms,
          curve: Curves.easeOutCubic,
        )
        .scale(
          begin: const Offset(0.95, 0.95),
          end: const Offset(1, 1),
        );
  }

  List<Widget> _buildFloatingCircles(double screenWidth, double screenHeight) {
    return [
      Positioned(
        top: -screenHeight * 0.03,
        right: -screenWidth * 0.08,
        child: Container(
          width: screenWidth * 0.35,
          height: screenWidth * 0.35,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.white.withOpacity(0.07),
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
        left: -screenWidth * 0.12,
        child: Container(
          width: screenWidth * 0.4,
          height: screenWidth * 0.4,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.white.withOpacity(0.05),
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
