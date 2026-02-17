import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patient_details_screen_body.dart';
import 'package:flutter/material.dart';

class PatientDetailsScreen extends StatefulWidget {
  const PatientDetailsScreen({super.key});

  @override
  State<PatientDetailsScreen> createState() => _PatientDetailsScreenState();
}

class _PatientDetailsScreenState extends State<PatientDetailsScreen> {
  late PatientModel patient;
  bool _initialized = false;
  bool _wasEdited = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      patient = PatientModel.fromJson(args);
      _initialized = true;
    }
  }

  void _onPatientUpdated(PatientModel updatedPatient) {
    setState(() {
      patient = updatedPatient;
      _wasEdited = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // Pop with edited flag so the patients list can refresh
        Navigator.of(context).pop(_wasEdited);
      },
      child: Scaffold(
        body: PatientDetailsScreenBody(
          patient: patient,
          onPatientUpdated: _onPatientUpdated,
        ),
      ),
    );
  }
}
