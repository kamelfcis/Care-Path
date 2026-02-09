import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/add_data.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'add_patient_state.dart';

class AddPatientCubit extends Cubit<AddPatientState> {
  AddPatientCubit() : super(AddPatientInitial());
  // form key and controllers for patient details
  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final notesController = TextEditingController();
  DateTime? selectedDate;
  // method to select date of birth
  selectDate(DateTime date) {
    selectedDate = date;
    emit(DateSelectedState());
  }

  // method to add patient
  addPatient() async {
    if (formKey.currentState!.validate()) {
      if (selectedDate == null) {
        emit(DateNotSelected());
        return;
      }
      if (notesController.text.isEmpty) {
        notesController.text = "No notes added.";
      }
      if (phoneController.text.length != 11) {
        emit(EnterValidPhoneNumber());
      }
      try {
        emit(AddPatientLoading());
        await addData(tableName: "patients", data: {
          "full_name": fullNameController.text,
          "email": emailController.text,
          "phone_number": phoneController.text,
          "date_of_birth": selectedDate!.toIso8601String(),
          "notes": notesController.text,
          "doctor_id": getIt<SupabaseClient>().auth.currentUser!.id
        });
        emit(AddPatientSuccess());
      } catch (e) {
        emit(AddPatientFailure(errorMessage: e.toString()));
      }
    }
  }
}
