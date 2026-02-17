import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'patients_state.dart';

class PatientsCubit extends Cubit<PatientsState> {
  PatientsCubit({this.typeFilter}) : super(PatientsInitial()) {
    getPatients();
  }

  /// Optional filter: 'ovarian', 'breast', or null (show all)
  final String? typeFilter;

  // variables
  List<PatientModel> patients = [];
  List<PatientModel> filteredPatients = [];

  // get patients for the logged-in doctor only
  getPatients() async {
    try {
      emit(GetPatientsLoading());
      final doctorId = getIt<SupabaseClient>().auth.currentUser!.id;
      final response = await getDataWithSpacificId(
        tableName: "patients",
        id: doctorId,
        primaryKey: "doctor_id",
      );
      patients = response.map((e) => PatientModel.fromJson(e)).toList();

      // Apply type filter if provided
      if (typeFilter != null) {
        patients = patients
            .where((p) => p.type.toLowerCase() == typeFilter!.toLowerCase())
            .toList();
      }

      filteredPatients = patients;
      emit(GetPatientsSuccess());
    } on Exception catch (e) {
      emit(GetPatientsFailure(errorMessage: e.toString()));
    }
  }

  // search patients
  searchPatients({required String query}) {
    if (query.isEmpty) {
      filteredPatients = patients;
    } else {
      filteredPatients = patients
          .where((patient) =>
              patient.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    emit(GetPatientsSuccess());
  }
}
