import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/remove_data.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
part 'analysis_history_state.dart';

class AnalysisHistoryCubit extends Cubit<AnalysisHistoryState> {
  AnalysisHistoryCubit() : super(AnalysisHistoryInitial()) {
    fetchAnalysisHistory();
  }

  List<AnalysisResultModel> allScans = [];

  /// Filtered lists
  List<AnalysisResultModel> weekScans = [];
  List<AnalysisResultModel> monthScans = [];
  List<AnalysisResultModel> yearScans = [];

  /// The currently visible list in the UI
  List<AnalysisResultModel> visibleScans = [];
  int selectedFilterIndex = 0;

  /// Fetch all scans related to the current doctor
  Future<void> fetchAnalysisHistory() async {
    try {
      emit(AnalysisHistoryLoading());

      final response = await getDataWithSpacificId(
        tableName: "patient_scans",
        id: getIt<SupabaseClient>().auth.currentUser!.id,
        primaryKey: "doctor_id",
      );

      allScans = response.map((e) => AnalysisResultModel.fromJson(e)).toList();

      _generateTimeFilters();
      visibleScans = allScans;
      emit(AnalysisHistoryLoaded());
    } catch (e) {
      emit(AnalysisHistoryError(message: e.toString()));
    }
  }

  /// Delete a scan by its ID
  Future<void> deleteScan(String scanId) async {
    try {
      await removeData(
        tableName: 'patient_scans',
        data: {'id': scanId},
      );

      // Remove from all local lists
      allScans.removeWhere((s) => s.id == scanId);
      weekScans.removeWhere((s) => s.id == scanId);
      monthScans.removeWhere((s) => s.id == scanId);
      yearScans.removeWhere((s) => s.id == scanId);
      visibleScans.removeWhere((s) => s.id == scanId);

      emit(ScanDeletedSuccess());
      // Re-apply current filter to refresh UI
      filterByDate(index: selectedFilterIndex);
    } catch (e) {
      log('Delete scan error: $e');
      emit(ScanDeletedError(message: e.toString()));
    }
  }

  void _generateTimeFilters() {
    final now = DateTime.now();

    weekScans = allScans.where((scan) {
      if (scan.createdAt == null) return false;
      final diff = now.difference(scan.createdAt!);
      return diff.inDays < 7;
    }).toList();

    monthScans = allScans.where((scan) {
      if (scan.createdAt == null) return false;
      return scan.createdAt!.month == now.month && scan.createdAt!.year == now.year;
    }).toList();

    yearScans = allScans.where((scan) {
      if (scan.createdAt == null) return false;
      return scan.createdAt!.year == now.year;
    }).toList();
  }

  /// Filter scans by selected date range
  void filterByDate({required int index}) {
    selectedFilterIndex = index;

    switch (index) {
      case 0:
        visibleScans = List.from(allScans);
        break;
      case 1:
        visibleScans = List.from(weekScans);
        break;
      case 2:
        visibleScans = List.from(monthScans);
        break;
      case 3:
        visibleScans = List.from(yearScans);
        break;
    }
    emit(FilterChanged());
  }
}
