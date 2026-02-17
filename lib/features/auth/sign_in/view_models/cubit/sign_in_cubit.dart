import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/auth/sign_in_with_password.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/models/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(SignInInitial());
  // var
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  // methods
  //-- signIn
  Future<void> signIn() async {
    if (formKey.currentState!.validate()) {
      try {
        emit(SignInLoading());
        await signInWithPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        await saveDoctorData();
        // Save login state persistently
        await getIt<CacheHelper>().setLoggedIn(true);
        emit(SignInSuccess());
      } on Exception catch (e) {
        emit(SignInFailure(message: e.toString()));
      }
    }
  }

  saveDoctorData() async {
    try {
      final response = await getDataWithSpacificId(
        tableName: "doctors",
        id: getIt<SupabaseClient>().auth.currentUser!.id.toString(),
        primaryKey: "id",
      );
      getIt<CacheHelper>().saveDoctorModel(DoctorModel.fromJson(response[0]));
    } catch (e) {
      throw Exception(e);
    }
  }

  // dispose
  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
