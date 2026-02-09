import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/widgets/have_account_or_not.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/widgets/sign_in_form.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/widgets/sign_in_header.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInScreenBody extends StatelessWidget {
  const SignInScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInCubit, SignInState>(
      listener: (context, state) {
        if (state is SignInSuccess) {
          context.pushAndRemoveUntilScreen(RouteNames.homeScreen);
          CustomQuickAlert.success(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Success",
            message: "Login successfully",
          );
        }
        if (state is SignInFailure) {
          CustomQuickAlert.error(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Error",
            message: state.message,
          );
        }
      },
      child: GradientBody(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.05,
              vertical: SizeConfig.height * 0.02,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: SizeConfig.height * 0.05),
                  SignInHeader(),
                  SizedBox(height: SizeConfig.height * 0.04),
                  SignInForm(),
                  SizedBox(height: SizeConfig.height * 0.08),
                  BlocBuilder<SignInCubit, SignInState>(
                    buildWhen: (previous, current) =>
                        current is SignInLoading || previous is SignInLoading,
                    builder: (context, state) {
                      return state is SignInLoading
                          ? const CircularProgressIndicator()
                          : CustomElevatedButtonWithIcon(
                              title: "Sign In",
                              onPressed: () {
                                context.read<SignInCubit>().signIn();
                              },
                            );
                    },
                  ),
                  SizedBox(height: SizeConfig.height * 0.01),
                  HaveAccountOrNot(
                    title: "Don't have an account? ",
                    btnTitle: "Sign Up",
                    onPressed: () {
                      context.pushScreen(RouteNames.signUpScreen);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
