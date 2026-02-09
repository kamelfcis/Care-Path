import 'package:detect_ovarian_cancer/core/utilies/assets/lotties/app_lotties.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/patients/patients_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/custom_failure_message.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/patient_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';

class PatientsListView extends StatelessWidget {
  const PatientsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(child: BlocBuilder<PatientsCubit, PatientsState>(
      builder: (context, state) {
        if (state is GetPatientsLoading) {
          return Center(
            child: LoadingAnimationWidget.threeArchedCircle(
              color: Colors.white,
              size: SizeConfig.width * 0.15,
            ),
          );
        }
        if (state is GetPatientsFailure) {
          CustomFailureMesage(errorMessage: state.errorMessage);
        }
        var patients = context.read<PatientsCubit>().filteredPatients;
        return RefreshIndicator(
          onRefresh: () => context.read<PatientsCubit>().getPatients(),
          color: AppColors.kPrimaryColor,
          backgroundColor: Colors.white,
          child: patients.isEmpty
              ? Lottie.asset(AppLotties.emptyLottie,fit: BoxFit.contain)
              : ListView.builder(
                  itemCount: patients.length,
                  itemBuilder: (context, index) {
                    return PatientListTile(
                      key: ValueKey(patients[index].id),
                      patientModel: patients[index],
                    );
                  },
                ),
        );
      },
    ));
  }
}
