import 'package:detect_ovarian_cancer/features/doctors/patient_details/view_models/cubit/patient_scans_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/custom_loading_indicator.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/empty_lottie.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patient_scans_list_view.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/custom_failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientScansSliver extends StatelessWidget {
  const PatientScansSliver({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientScansCubit, PatientScansState>(
      builder: (context, state) {
        if (state is GetPatientScansLoading) {
          return SliverToBoxAdapter(child: CustomLoadingIndicator());
        } else if (state is GetPatientScansFailure) {
          return SliverToBoxAdapter(
            child: CustomFailureMesage(errorMessage: state.message),
          );
        }
        var scans = context.read<PatientScansCubit>().patientScans;
        if (scans.isEmpty) {
          return SliverToBoxAdapter(child: EmptyLottie());
        }
        return PatientScansSliverList(scans: scans);
      },
    );
  }
}
