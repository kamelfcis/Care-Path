import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:meta/meta.dart';
part 'patient_scans_state.dart';

class PatientScansCubit extends Cubit<PatientScansState> {
  PatientScansCubit({required this.patientId}) : super(PatientScansInitial()){
    fetchPatientScans();
  }
  final String patientId;
  List<AnalysisResultModel> patientScans = [];

  // fetch scans
  fetchPatientScans() async {
    try {
      emit(GetPatientScansLoading());
      final response = await getDataWithSpacificId(
        tableName: "patient_scans",
        id: patientId,
        primaryKey: "patient_id",
      );
      patientScans =
          response.map((e) => AnalysisResultModel.fromJson(e)).toList();
      emit(GetPatientScansSuccess());
    } catch (e) {
      emit(GetPatientScansFailure(message: e.toString()));
    }
  }
}
