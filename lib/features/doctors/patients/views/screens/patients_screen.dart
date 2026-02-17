import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/patients/patients_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/add_patient_floating_action_button.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/patients_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientsScreen extends StatelessWidget {
  const PatientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final typeFilter = context.read<PatientsCubit>().typeFilter;
    return Scaffold(
      body: PatientsScreenBody(),
      floatingActionButton: AddPatientFloatingActionButton(
        defaultType: typeFilter,
      ),
    );
  }
}









