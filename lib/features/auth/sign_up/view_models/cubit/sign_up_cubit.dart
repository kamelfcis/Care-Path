import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/auth/sign_up_with_password.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/add_data.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/models/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final hospitalController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool agreedToTerms = false;

  void toggleTerms(bool value) {
    agreedToTerms = value;
  }

  Future<void> signUp() async {
    if (!formKey.currentState!.validate()) return;

    if (passwordController.text != confirmPasswordController.text) {
      emit(SignUpFailure(message: "Passwords do not match."));
      return;
    }

    if (!agreedToTerms) {
      emit(SignUpFailure(message: "Please agree to the Terms & Conditions."));
      return;
    }

    try {
      emit(SignUpLoading());

      // 1. Create auth user in Supabase
      await signUpWithPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      // 2. Save doctor data to the doctors table
      final userId = getIt<SupabaseClient>().auth.currentUser?.id;
      if (userId != null) {
        final doctorData = {
          "id": userId,
          "full_name": nameController.text.trim(),
          "email": emailController.text.trim(),
          "hospital": hospitalController.text.trim(),
        };
        await addData(tableName: "doctors", data: doctorData);

        // 3. Cache doctor model locally
        getIt<CacheHelper>().saveDoctorModel(DoctorModel.fromJson(doctorData));
      }

      // 4. Save login state persistently
      await getIt<CacheHelper>().setLoggedIn(true);

      emit(SignUpSuccess());
    } on Exception catch (e) {
      emit(SignUpFailure(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    hospitalController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}

