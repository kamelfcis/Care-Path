import 'dart:developer';

import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/error/supabase_exceptions.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> updateData({
  required String tableName,
  required String id,
  required Map<String, dynamic> data,
  String primaryKey = 'id',
}) async {
  final supabase = getIt<SupabaseClient>();

  try {
    await supabase.from(tableName).update(data).eq(primaryKey, id);
    log('✅ Data updated successfully!');
  } catch (e) {
    throw SupabaseExceptions(errorMessage: '❌ Error while updating data: $e');
  }
}





