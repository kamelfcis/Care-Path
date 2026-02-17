import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/error/supabase_exceptions.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/auth/handel_auth_error.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> updatePassword(String newPassword) async {
  try {
    await getIt<SupabaseClient>().auth.updateUser(
      UserAttributes(password: newPassword),
    );
  } on AuthException catch (e) {
    throw SupabaseExceptions(errorMessage: handleAuthError(e));
  } catch (e) {
    throw SupabaseExceptions(errorMessage: e.toString());
  }
}





