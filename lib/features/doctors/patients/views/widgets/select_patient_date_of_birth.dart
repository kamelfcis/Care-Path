import 'package:birth_picker/birth_picker.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/add_patient/add_patient_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectPatientDateOfBirth extends StatelessWidget {
  const SelectPatientDateOfBirth({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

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
        BirthPicker(
          focusColor: AppColors.kPrimaryButtonColor,
          decorationBuilder: (context) => BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          textStyle: AppTextStyles.title14White70.copyWith(
            fontSize: isSmallScreen ? 13 : 14,
            color: Colors.white.withOpacity(0.9),
          ),
          iconColor: Colors.white.withOpacity(0.7),
          onChanged: (dateTime) {
            if (dateTime != null) {
              context.read<AddPatientCubit>().selectedDate = dateTime;
            }
          },
        ),
      ],
    );
  }
}
