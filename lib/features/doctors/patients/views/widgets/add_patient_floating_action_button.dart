import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/add_patient/add_patient_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/add_patient_modal_bottom_sheet_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPatientFloatingActionButton extends StatelessWidget {
  const AddPatientFloatingActionButton({super.key, this.defaultType});

  final String? defaultType;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.kPrimaryButtonColor,
            AppColors.kThirdButtonColor,
            AppColors.kFourthButtonColor,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.kPrimaryButtonColor.withOpacity(0.4),
            blurRadius: 16,
            offset: const Offset(0, 6),
            spreadRadius: 1,
          ),
          BoxShadow(
            color: AppColors.kFourthButtonColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: FloatingActionButton(
        backgroundColor: Colors.transparent,
        elevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            barrierColor: Colors.black.withOpacity(0.5),
            builder: (context) {
              return BlocProvider(
                create: (context) => AddPatientCubit()
                  ..selectedType = defaultType ?? 'ovarian',
                child: const AddPatientModalBottomSheetBody(),
              );
            },
          );
        },
        child: Icon(
          Icons.person_add_alt_1_rounded,
          size: screenWidth * 0.065,
          color: Colors.white,
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 500.ms)
        .scale(
          begin: const Offset(0.7, 0.7),
          end: const Offset(1, 1),
          duration: 700.ms,
          delay: 500.ms,
          curve: Curves.elasticOut,
        );
  }
}
