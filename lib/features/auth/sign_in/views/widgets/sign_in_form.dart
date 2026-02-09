import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/widgets/forget_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<SignInCubit>();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.04,
        vertical: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        color: Colors.white10.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Form(
        key: cubit.formKey,
        child: Column(
          children: [
            CustomTextFormFieldWithTitle(
              title: "Email Address",
              hintText: "doctor@hospital.com",
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              controller: cubit.emailController,
            ),
            SizedBox(height: SizeConfig.height * 0.01),
            CustomTextFormFieldWithTitle(
              title: "Password",
              hintText: "Create a password",
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              controller: cubit.passwordController,
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            ForgetPassword(),
          ],
        ),
      ),
    );
  }
}

