import 'package:birth_picker/birth_picker.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/add_patient/add_patient_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectPatientDateOfBirth extends StatelessWidget {
  const SelectPatientDateOfBirth({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Date of Birth",
          style: AppTextStyles.title16White70,
        ),
        SizedBox(height: SizeConfig.height * 0.004),
        BirthPicker(
          focusColor: AppColors.kPrimaryButtonColor,
          decorationBuilder: (context) => BoxDecoration(
            color: Colors.white10.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withOpacity(0.5),
              width: 1,
            ),
          ),
          textStyle: AppTextStyles.title14White70,
          iconColor: Colors.white,
          onChanged: (dateTime) {
            if (dateTime != null) {
              context.read<AddPatientCubit>().selectedDate = dateTime;
            } else {
              print('Invalid Date');
            }
          },
        ),
      ],
    );
  }
}
