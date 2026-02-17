import 'dart:ui';
import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/add_patient/add_patient_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/select_patient_date_of_birth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class AddPatientFormFields extends StatelessWidget {
  const AddPatientFormFields({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddPatientCubit>();
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    final fieldSpacing =
        isSmallScreen ? screenHeight * 0.012 : screenHeight * 0.016;

    return Form(
      key: cubit.formKey,
      child: Column(
        children: [
              // ===== Type Selection Section =====
              _buildGlassSection(
                screenWidth: screenWidth,
                screenHeight: screenHeight,
                isSmallScreen: isSmallScreen,
                sectionTitle: "Detection Type",
                sectionIcon: Icons.category_rounded,
                delay: 250.ms,
                child: _PatientTypeSelector(),
              ),

              SizedBox(
                  height:
                      isSmallScreen ? screenHeight * 0.015 : screenHeight * 0.02),

              // ===== Personal Info Section =====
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

                    SelectPatientDateOfBirth()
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

              // ===== Medical Notes Section =====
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
      BuildContext context, AddPatientCubit cubit, bool isSmallScreen) {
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
          onCountryChanged: (country) {
            // Country changed — phone number prefix updated automatically
          },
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
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, -3),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section header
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
                  height:
                      isSmallScreen ? screenHeight * 0.012 : screenHeight * 0.018),

              // Divider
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
                  height:
                      isSmallScreen ? screenHeight * 0.012 : screenHeight * 0.016),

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

/// A premium animated toggle selector for patient type (Ovarian / Breast)
class _PatientTypeSelector extends StatelessWidget {
  const _PatientTypeSelector();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return BlocBuilder<AddPatientCubit, AddPatientState>(
      buildWhen: (previous, current) =>
          current is PatientTypeSelected || current is AddPatientInitial,
      builder: (context, state) {
        final cubit = context.read<AddPatientCubit>();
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
                  child: _TypeOptionCard(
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
                  child: _TypeOptionCard(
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

class _TypeOptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final Color selectedColor;
  final VoidCallback onTap;

  const _TypeOptionCard({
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
                color: isSelected
                    ? Colors.white
                    : Colors.white.withOpacity(0.6),
                fontSize: isSmallScreen ? 14 : 15,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: 0.3,
              ),
            ),
            SizedBox(height: 2),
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
