import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'home_stats_state.dart';

class HomeStatsCubit extends Cubit<HomeStatsState> {
  HomeStatsCubit() : super(HomeStatsInitial()) {
    fetchStats();
  }

  int ovarianTotal = 0;
  int ovarianThisWeek = 0;
  int breastTotal = 0;
  int breastThisWeek = 0;

  Future<void> fetchStats() async {
    try {
      emit(HomeStatsLoading());

      final supabase = getIt<SupabaseClient>();
      final doctorId = supabase.auth.currentUser!.id;

      // Get all scans for this doctor, joined with the patient's type
      final response = await supabase
          .from('patient_scans')
          .select('id, created_at, patients!inner(type)')
          .eq('doctor_id', doctorId);

      // Calculate the start of this week (Monday)
      final now = DateTime.now();
      final weekStart = DateTime(now.year, now.month, now.day)
          .subtract(Duration(days: now.weekday - 1));

      for (final scan in response) {
        final patientData = scan['patients'];
        final type = patientData is Map ? patientData['type'] as String? : null;
        final createdAt = DateTime.tryParse(scan['created_at'] ?? '');
        final isThisWeek = createdAt != null && createdAt.isAfter(weekStart);

        if (type == 'ovarian') {
          ovarianTotal++;
          if (isThisWeek) ovarianThisWeek++;
        } else if (type == 'breast') {
          breastTotal++;
          if (isThisWeek) breastThisWeek++;
        }
      }

      emit(HomeStatsLoaded());
    } catch (e) {
      emit(HomeStatsError(message: e.toString()));
    }
  }
}





