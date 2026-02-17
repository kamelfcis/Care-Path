import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/network/supabase/auth/change_password.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit() : super(ForgetPasswordInitial());

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  Future<void> resetPassword() async {
    if (formKey.currentState!.validate()) {
      try {
        emit(ForgetPasswordLoading());
        await forgetPassword(emailController.text.trim());
        emit(ForgetPasswordSuccess());
      } on Exception catch (e) {
        emit(ForgetPasswordFailure(message: e.toString()));
      }
    }
  }

  void resetState() {
    emit(ForgetPasswordInitial());
  }

  @override
  Future<void> close() {
    emailController.dispose();
    return super.close();
  }
}






