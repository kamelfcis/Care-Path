import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/add_patient_floating_action_button.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/patients_screen_body.dart';
import 'package:flutter/material.dart';

class PatientsScreen extends StatelessWidget {
  const PatientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PatientsScreenBody(),
      floatingActionButton: AddPatientFloatingActionButton(),
    );
  }
}









