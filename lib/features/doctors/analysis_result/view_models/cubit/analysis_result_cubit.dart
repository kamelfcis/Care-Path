import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/add_data.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:meta/meta.dart';
part 'analysis_result_state.dart';

class AnalysisResultCubit extends Cubit<AnalysisResultState> {
  AnalysisResultCubit({required this.analysisResultModel})
      : super(AnalysisResultInitial());
  final AnalysisResultModel analysisResultModel;
  // save result to history
  saveResultToHistory() async {
    try {
      emit(SaveAnalysisResultLoading());
      await addData(
        tableName: 'patient_scans',
        data: analysisResultModel.toJson(),
      );
      emit(SaveAnalysisResultSuccess());
    } on Exception catch (e) {
      emit(SaveAnalysisResultFailure(message: e.toString()));
    }
  }
}
