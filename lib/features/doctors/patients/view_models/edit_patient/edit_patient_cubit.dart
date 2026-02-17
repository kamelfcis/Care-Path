import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/update_data.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:flutter/material.dart';
part 'edit_patient_state.dart';

class EditPatientCubit extends Cubit<EditPatientState> {
  EditPatientCubit({required this.patient}) : super(EditPatientInitial()) {
    // Pre-fill controllers with existing patient data
    fullNameController.text = patient.name;
    emailController.text = patient.email;
    phoneController.text = patient.phoneNumber;
    notesController.text = patient.notes ?? '';
    selectedDate = patient.dateOfBirth;
    selectedType = patient.type;
    completePhoneNumber = patient.phoneNumber;
  }

  final PatientModel patient;

  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final notesController = TextEditingController();
  DateTime? selectedDate;
  String completePhoneNumber = '';
  String selectedType = 'ovarian';

  void selectType(String type) {
    selectedType = type;
    emit(EditPatientTypeSelected());
  }

  void selectDate(DateTime date) {
    selectedDate = date;
    emit(EditDateSelectedState());
  }

  Future<void> updatePatient() async {
    if (formKey.currentState!.validate()) {
      if (selectedDate == null) {
        emit(EditDateNotSelected());
        return;
      }
      if (completePhoneNumber.isEmpty && phoneController.text.isEmpty) {
        emit(EditEnterValidPhoneNumber());
        return;
      }
      try {
        emit(EditPatientLoading());

        final updatedData = {
          "full_name": fullNameController.text,
          "email": emailController.text,
          "phone_number": completePhoneNumber.isNotEmpty
              ? completePhoneNumber
              : phoneController.text,
          "date_of_birth": selectedDate!.toIso8601String(),
          "notes": notesController.text.isEmpty
              ? "No notes added."
              : notesController.text,
          "type": selectedType,
        };

        await updateData(
          tableName: "patients",
          id: patient.id,
          data: updatedData,
        );

        // Build the updated PatientModel
        final updatedPatient = PatientModel(
          id: patient.id,
          name: fullNameController.text,
          email: emailController.text,
          dateOfBirth: selectedDate!,
          phoneNumber: completePhoneNumber.isNotEmpty
              ? completePhoneNumber
              : phoneController.text,
          notes: notesController.text.isEmpty
              ? "No notes added."
              : notesController.text,
          type: selectedType,
        );

        emit(EditPatientSuccess(updatedPatient: updatedPatient));
      } catch (e) {
        emit(EditPatientFailure(errorMessage: e.toString()));
      }
    }
  }

  @override
  Future<void> close() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    notesController.dispose();
    return super.close();
  }
}





