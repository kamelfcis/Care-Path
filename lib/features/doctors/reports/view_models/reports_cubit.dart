import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';

part 'reports_state.dart';

class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit({this.scanTypeFilter}) : super(ReportsInitial()) {
    fetchReports();
  }

  final String? scanTypeFilter;

  List<AnalysisResultModel> allScans = [];

  /// Filtered lists
  List<AnalysisResultModel> weekScans = [];
  List<AnalysisResultModel> monthScans = [];
  List<AnalysisResultModel> yearScans = [];

  /// The currently visible list in the UI
  List<AnalysisResultModel> visibleScans = [];
  int selectedFilterIndex = 0;

  // Stats
  int get totalScans => visibleScans.length;

  int get malignantCount => visibleScans
      .where((s) =>
          s.predicatedLable.toLowerCase().contains('malignant') &&
          !s.predicatedLable.toLowerCase().contains('benign'))
      .length;

  int get benignCount => visibleScans
      .where((s) => s.predicatedLable.toLowerCase().contains('benign'))
      .length;

  int get suspiciousCount => visibleScans
      .where((s) => s.predicatedLable.toLowerCase().contains('suspicious'))
      .length;

  int get otherCount =>
      totalScans - malignantCount - benignCount - suspiciousCount;

  /// Monthly scan counts (last 6 months) based on visibleScans
  Map<String, int> get monthlyData {
    final now = DateTime.now();
    final data = <String, int>{};
    for (var i = 5; i >= 0; i--) {
      final month = DateTime(now.year, now.month - i, 1);
      final key = _monthName(month.month);
      data[key] = 0;
    }
    for (final scan in visibleScans) {
      if (scan.createdAt != null) {
        final key = _monthName(scan.createdAt!.month);
        if (data.containsKey(key)) {
          data[key] = data[key]! + 1;
        }
      }
    }
    return data;
  }

  String _monthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  /// Fetch all scans for this doctor, optionally filtered by scan type
  Future<void> fetchReports() async {
    try {
      emit(ReportsLoading());

      final supabase = getIt<SupabaseClient>();
      final doctorId = supabase.auth.currentUser!.id;

      // Fetch scans with patient info for type filtering
      List<dynamic> response;

      if (scanTypeFilter != null) {
        // Join with patients table to filter by type
        response = await supabase
            .from('patient_scans')
            .select('*, patients!fk_patient(type, full_name)')
            .eq('doctor_id', doctorId)
            .order('created_at', ascending: false);
      } else {
        response = await supabase
            .from('patient_scans')
            .select()
            .eq('doctor_id', doctorId)
            .order('created_at', ascending: false);
      }

      allScans = [];
      for (final item in response) {
        // If we have a type filter, check the patient's type
        if (scanTypeFilter != null) {
          final patient = item['patients'];
          if (patient != null) {
            final patientType = (patient['type'] ?? '').toString().toLowerCase();
            if (patientType != scanTypeFilter!.toLowerCase()) {
              continue;
            }
          } else {
            // Skip scans without a patient association when filtering
            continue;
          }
        }
        allScans.add(AnalysisResultModel.fromJson(item));
      }

      _generateTimeFilters();
      visibleScans = List.from(allScans);
      emit(ReportsLoaded());
    } catch (e) {
      log('ReportsCubit.fetchReports error: $e');
      emit(ReportsError(message: e.toString()));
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
      return scan.createdAt!.month == now.month &&
          scan.createdAt!.year == now.year;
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
    emit(ReportsFilterChanged());
  }
}





