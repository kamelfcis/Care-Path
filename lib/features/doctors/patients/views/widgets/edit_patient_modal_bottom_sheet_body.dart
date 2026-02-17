import 'dart:ui';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/components/custom_circular_progress_indecator.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/edit_patient/edit_patient_cubit.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class EditPatientModalBottomSheetBody extends StatelessWidget {
  const EditPatientModalBottomSheetBody({
    super.key,
    required this.patient,
  });

  final PatientModel patient;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return BlocProvider(
      create: (context) => EditPatientCubit(patient: patient),
      child: BlocListener<EditPatientCubit, EditPatientState>(
        listener: (context, state) {
          if (state is EditPatientFailure) {
            CustomQuickAlert.error(
              animationType: CustomQuickAlertAnimationType.scale,
              title: "Error",
              message: state.errorMessage,
            );
          }
          if (state is EditPatientSuccess) {
            Navigator.of(context).pop(state.updatedPatient);
            CustomQuickAlert.success(
              animationType: CustomQuickAlertAnimationType.scale,
              title: "Success",
              message: "Patient updated successfully",
            );
          }
          if (state is EditDateNotSelected) {
            CustomQuickAlert.info(
              animationType: CustomQuickAlertAnimationType.slideInDown,
              title: "Info",
              message: "Please select date of birth",
            );
          }
          if (state is EditEnterValidPhoneNumber) {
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
                  // Floating decorative circles
                  ..._buildFloatingCircles(screenWidth, screenHeight),

                  // Main content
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
                          // Drag Handle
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

                          // Header + Form + Button
                          Expanded(
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                children: [
                                  // Premium Header
                                  _buildPremiumHeader(context, screenHeight,
                                      screenWidth, isSmallScreen),

                                  SizedBox(
                                      height: isSmallScreen
                                          ? screenHeight * 0.015
                                          : screenHeight * 0.02),

                                  // Form Fields
                                  _EditPatientFormFields(patient: patient),

                                  SizedBox(
                                      height: isSmallScreen
                                          ? screenHeight * 0.015
                                          : screenHeight * 0.02),

                                  // Submit Button
                                  BlocBuilder<EditPatientCubit,
                                      EditPatientState>(
                                    builder: (context, state) {
                                      if (state is EditPatientLoading) {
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
                                        title: "Update Patient",
                                        icon: Icons.save_rounded,
                                        onPressed: () {
                                          context
                                              .read<EditPatientCubit>()
                                              .updatePatient();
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
                                            color:
                                                Colors.white.withOpacity(0.25),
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

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Edit Patient",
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
                      "Update ${patient.name}'s details",
                      style: AppTextStyles.title14White70.copyWith(
                        fontSize: isSmallScreen ? 12 : 13,
                        color: Colors.white.withOpacity(0.6),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    )
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 350.ms)
                        .moveX(begin: -10, end: 0),
                  ],
                ),
              ),

              Container(
                padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.cyan.withOpacity(0.25),
                      Colors.blue.withOpacity(0.1),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.cyan.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.edit_rounded,
                  color: Colors.cyan.shade200,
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
        .moveY(begin: -25, end: 0, duration: 600.ms, curve: Curves.easeOutCubic)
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
                Colors.cyan.withOpacity(0.07),
                Colors.cyan.withOpacity(0.02),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ).animate().fadeIn(duration: 1500.ms).scale(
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
                Colors.blue.withOpacity(0.05),
                Colors.blue.withOpacity(0.01),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ).animate().fadeIn(duration: 1500.ms, delay: 300.ms).scale(
            begin: const Offset(0.8, 0.8),
            end: const Offset(1, 1),
            duration: 2000.ms,
          ),
    ];
  }
}

/// Edit patient form with pre-filled data
class _EditPatientFormFields extends StatelessWidget {
  const _EditPatientFormFields({required this.patient});

  final PatientModel patient;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditPatientCubit>();
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    final fieldSpacing =
        isSmallScreen ? screenHeight * 0.012 : screenHeight * 0.016;

    return Form(
      key: cubit.formKey,
      child: Column(
        children: [
          // Type Selection
          _buildGlassSection(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
            isSmallScreen: isSmallScreen,
            sectionTitle: "Detection Type",
            sectionIcon: Icons.category_rounded,
            delay: 250.ms,
            child: _EditPatientTypeSelector(),
          ),

          SizedBox(
              height:
                  isSmallScreen ? screenHeight * 0.015 : screenHeight * 0.02),

          // Personal Information
          _buildGlassSection(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
            isSmallScreen: isSmallScreen,
            sectionTitle: "Personal Information",
            sectionIcon: Icons.person_outline_rounded,
            delay: 400.ms,
            child: Column(
              children: [
                CustomTextFormFieldWithTitle(
                  title: "Full Name",
                  hintText: "Enter patient full name",
                  prefixIcon: Icons.person_rounded,
                  controller: cubit.fullNameController,
                )
                    .animate()
                    .fadeIn(duration: 500.ms, delay: 500.ms)
                    .moveX(begin: -20, end: 0)
                    .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1)),

                SizedBox(height: fieldSpacing),

                // Date of birth display + picker
                _EditDateOfBirthField()
                    .animate()
                    .fadeIn(duration: 500.ms, delay: 600.ms)
                    .moveX(begin: -20, end: 0)
                    .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1)),

                SizedBox(height: fieldSpacing),

                _buildPhoneField(context, cubit, isSmallScreen)
                    .animate()
                    .fadeIn(duration: 500.ms, delay: 700.ms)
                    .moveX(begin: -20, end: 0)
                    .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1)),

                SizedBox(height: fieldSpacing),

                CustomTextFormFieldWithTitle(
                  title: "Email Address",
                  hintText: "patient@example.com",
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email_rounded,
                  controller: cubit.emailController,
                )
                    .animate()
                    .fadeIn(duration: 500.ms, delay: 800.ms)
                    .moveX(begin: -20, end: 0)
                    .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1)),
              ],
            ),
          ),

          SizedBox(
              height:
                  isSmallScreen ? screenHeight * 0.015 : screenHeight * 0.02),

          // Medical Notes
          _buildGlassSection(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
            isSmallScreen: isSmallScreen,
            sectionTitle: "Medical Notes",
            sectionIcon: Icons.note_alt_rounded,
            delay: 850.ms,
            child: CustomTextFormFieldWithTitle(
              title: "Notes",
              hintText: "Enter patient notes, symptoms, or observations...",
              maxLines: isSmallScreen ? 3 : 4,
              enableValidator: false,
              prefixIcon: Icons.edit_note_rounded,
              controller: cubit.notesController,
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 950.ms)
                .moveX(begin: -20, end: 0)
                .scale(
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1, 1)),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneField(
      BuildContext context, EditPatientCubit cubit, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 4),
          child: Text(
            "Phone Number",
            style: AppTextStyles.title16White70.copyWith(
              fontSize: isSmallScreen ? 13 : 14,
              fontWeight: FontWeight.w500,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.002),
        IntlPhoneField(
          controller: cubit.phoneController,
          keyboardType: TextInputType.phone,
          initialCountryCode: 'EG',
          disableLengthCheck: false,
          dropdownIconPosition: IconPosition.trailing,
          flagsButtonPadding: const EdgeInsets.only(left: 12, right: 4),
          dropdownIcon: Icon(
            Icons.arrow_drop_down_rounded,
            color: Colors.white.withOpacity(0.7),
            size: isSmallScreen ? 22 : 24,
          ),
          dropdownTextStyle: AppTextStyles.title14White70.copyWith(
            fontSize: isSmallScreen ? 13 : 14,
            color: Colors.white.withOpacity(0.9),
          ),
          style: AppTextStyles.title18White.copyWith(
            color: Colors.white.withOpacity(0.9),
            fontSize: isSmallScreen ? 15 : 16,
          ),
          dropdownDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          decoration: InputDecoration(
            hintText: "Enter phone number",
            filled: true,
            fillColor: Colors.white.withOpacity(0.08),
            contentPadding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.035,
              vertical: isSmallScreen
                  ? MediaQuery.of(context).size.height * 0.014
                  : MediaQuery.of(context).size.height * 0.016,
            ),
            hintStyle: AppTextStyles.title14White70.copyWith(
              color: Colors.white.withOpacity(0.4),
              fontSize: isSmallScreen ? 13 : 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.white.withOpacity(0.5),
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.red.shade300.withOpacity(0.7),
                width: 1,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.red.shade300.withOpacity(0.7),
                width: 1,
              ),
            ),
            errorStyle: TextStyle(
              color: Colors.red.shade300,
              fontSize: 12,
            ),
          ),
          onChanged: (phone) {
            cubit.completePhoneNumber = phone.completeNumber;
          },
          onCountryChanged: (country) {},
        ),
      ],
    );
  }

  Widget _buildGlassSection({
    required double screenWidth,
    required double screenHeight,
    required bool isSmallScreen,
    required String sectionTitle,
    required IconData sectionIcon,
    required Duration delay,
    required Widget child,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.045,
            vertical:
                isSmallScreen ? screenHeight * 0.018 : screenHeight * 0.022,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.28),
                Colors.white.withOpacity(0.12),
              ],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Colors.white.withOpacity(0.35),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(isSmallScreen ? 6 : 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                      ),
                    ),
                    child: Icon(
                      sectionIcon,
                      color: Colors.white.withOpacity(0.9),
                      size: isSmallScreen ? 16 : 18,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.025),
                  Text(
                    sectionTitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: isSmallScreen ? 14 : 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: delay)
                  .moveX(begin: -15, end: 0),

              SizedBox(
                  height: isSmallScreen
                      ? screenHeight * 0.012
                      : screenHeight * 0.018),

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
              )
                  .animate()
                  .fadeIn(duration: 400.ms, delay: delay + 100.ms)
                  .scaleX(begin: 0, end: 1, curve: Curves.easeOut),

              SizedBox(
                  height: isSmallScreen
                      ? screenHeight * 0.012
                      : screenHeight * 0.016),

              child,
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: delay - 50.ms, curve: Curves.easeOut)
        .moveY(
          begin: 40,
          end: 0,
          duration: 600.ms,
          delay: delay - 50.ms,
          curve: Curves.easeOutCubic,
        )
        .scale(
          begin: const Offset(0.93, 0.93),
          end: const Offset(1, 1),
        );
  }
}

/// Date of birth field for editing — uses a date picker dialog
class _EditDateOfBirthField extends StatelessWidget {
  const _EditDateOfBirthField();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return BlocBuilder<EditPatientCubit, EditPatientState>(
      buildWhen: (previous, current) =>
          current is EditDateSelectedState || current is EditPatientInitial,
      builder: (context, state) {
        final cubit = context.read<EditPatientCubit>();
        final date = cubit.selectedDate;
        final displayDate = date != null
            ? DateFormat('dd / MM / yyyy').format(date)
            : 'Select date of birth';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 4),
              child: Text(
                "Date of Birth",
                style: AppTextStyles.title16White70.copyWith(
                  fontSize: isSmallScreen ? 13 : 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.004),
            GestureDetector(
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: date ?? DateTime(2000),
                  firstDate: DateTime(1920),
                  lastDate: DateTime.now(),
                  builder: (context, child) {
                    return Theme(
                      data: ThemeData.dark().copyWith(
                        colorScheme: ColorScheme.dark(
                          primary: Colors.cyan.shade300,
                          onPrimary: Colors.white,
                          surface: const Color(0xFF1B3992),
                          onSurface: Colors.white,
                        ),
                        dialogBackgroundColor: const Color(0xFF0F2557),
                      ),
                      child: child!,
                    );
                  },
                );
                if (picked != null) {
                  cubit.selectDate(picked);
                }
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.035,
                  vertical: isSmallScreen
                      ? screenHeight * 0.016
                      : screenHeight * 0.018,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.cake_rounded,
                      color: Colors.white.withOpacity(0.6),
                      size: isSmallScreen ? 20 : 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        displayDate,
                        style: TextStyle(
                          color: date != null
                              ? Colors.white.withOpacity(0.9)
                              : Colors.white.withOpacity(0.4),
                          fontSize: isSmallScreen ? 14 : 15,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.calendar_today_rounded,
                      color: Colors.white.withOpacity(0.5),
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Type selector for editing patient type
class _EditPatientTypeSelector extends StatelessWidget {
  const _EditPatientTypeSelector();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return BlocBuilder<EditPatientCubit, EditPatientState>(
      buildWhen: (previous, current) =>
          current is EditPatientTypeSelected || current is EditPatientInitial,
      builder: (context, state) {
        final cubit = context.read<EditPatientCubit>();
        final selectedType = cubit.selectedType;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 8),
              child: Text(
                "Select the detection type for this patient",
                style: AppTextStyles.title14White70.copyWith(
                  fontSize: isSmallScreen ? 12 : 13,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: _TypeCard(
                    icon: Icons.medical_services_rounded,
                    title: "Ovarian",
                    subtitle: "Cancer Detection",
                    isSelected: selectedType == 'ovarian',
                    selectedColor: Colors.blue.shade300,
                    onTap: () => cubit.selectType('ovarian'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _TypeCard(
                    icon: Icons.favorite_rounded,
                    title: "Breast",
                    subtitle: "Cancer Detection",
                    isSelected: selectedType == 'breast',
                    selectedColor: Colors.pinkAccent.shade100,
                    onTap: () => cubit.selectType('breast'),
                  ),
                ),
              ],
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 350.ms)
                .moveY(begin: 15, end: 0),
          ],
        );
      },
    );
  }
}

class _TypeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final Color selectedColor;
  final VoidCallback onTap;

  const _TypeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.selectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: isSmallScreen ? 12 : 16,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isSelected
                ? [
                    selectedColor.withOpacity(0.3),
                    selectedColor.withOpacity(0.15),
                  ]
                : [
                    Colors.white.withOpacity(0.08),
                    Colors.white.withOpacity(0.04),
                  ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? selectedColor.withOpacity(0.6)
                : Colors.white.withOpacity(0.15),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: selectedColor.withOpacity(0.2),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ]
              : [],
        ),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? selectedColor.withOpacity(0.2)
                    : Colors.white.withOpacity(0.08),
                border: Border.all(
                  color: isSelected
                      ? selectedColor.withOpacity(0.4)
                      : Colors.white.withOpacity(0.12),
                ),
              ),
              child: Icon(
                icon,
                color: isSelected
                    ? selectedColor
                    : Colors.white.withOpacity(0.5),
                size: isSmallScreen ? 22 : 26,
              ),
            ),
            SizedBox(height: isSmallScreen ? 6 : 8),
            Text(
              title,
              style: TextStyle(
                color:
                    isSelected ? Colors.white : Colors.white.withOpacity(0.6),
                fontSize: isSmallScreen ? 14 : 15,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                color: isSelected
                    ? Colors.white.withOpacity(0.7)
                    : Colors.white.withOpacity(0.4),
                fontSize: isSmallScreen ? 10 : 11,
              ),
            ),
            SizedBox(height: isSmallScreen ? 4 : 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: isSelected ? 20 : 0,
              height: 3,
              decoration: BoxDecoration(
                color: selectedColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

