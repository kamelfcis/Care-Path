import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patient_details_screen_body.dart';
import 'package:flutter/material.dart';

class PatientDetailsScreen extends StatelessWidget {
  const PatientDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    var patient = PatientModel.fromJson(args);
    return Scaffold(
      body: PatientDetailsScreenBody(
        patient: patient,
      ),
    );
  }
}

