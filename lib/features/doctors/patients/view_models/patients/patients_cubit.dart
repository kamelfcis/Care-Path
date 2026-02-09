import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/get_data.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:meta/meta.dart';

part 'patients_state.dart';

class PatientsCubit extends Cubit<PatientsState> {
  PatientsCubit() : super(PatientsInitial()){
    getPatients();
  }
  // variables
  List<PatientModel> patients = [];
  List<PatientModel> filteredPatients = [];
  // get patients
  getPatients() async {
    try {
      emit(GetPatientsLoading());
      await getData(tableName: "patients").then((value) {
        patients = value.map((e) => PatientModel.fromJson(e)).toList();
        filteredPatients = patients;
        emit(GetPatientsSuccess());
      });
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
