import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/core/components/custom_circular_progress_indecator.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/components/custom_icon_button.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/add_patient/add_patient_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/add_patient_form_fields.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPatientModalBottomSheetBody extends StatelessWidget {
  const AddPatientModalBottomSheetBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddPatientCubit, AddPatientState>(
      listener: (context, state) {
        if (state is AddPatientFailure) {
          CustomQuickAlert.error(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Error",
            message: state.errorMessage,
          );
        }
        if (state is AddPatientSuccess) {
          context.popScreen();
          CustomQuickAlert.success(
            animationType: CustomQuickAlertAnimationType.scale,
            title: "Success",
            message: "Patient added successfully",
          );
        }
        if (state is DateNotSelected) {
          CustomQuickAlert.info(
            animationType: CustomQuickAlertAnimationType.slideInDown,
            title: "Info",
            message: "Please select date of birth",
          );
        }
        if (state is EnterValidPhoneNumber) {
          CustomQuickAlert.info(
            animationType: CustomQuickAlertAnimationType.slideInDown,
            title: "Info",
            message: "Please enter valid phone number",
          );
        }
      },
      child: GradientBody(
        child: DraggableScrollableSheet(
          expand: true,
          maxChildSize: 0.93,
          initialChildSize: 0.93,
          minChildSize: 0.93,
          builder: (context, scrollController) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  top: SizeConfig.height * 0.02,
                  left: SizeConfig.width * 0.03,
                  right: SizeConfig.width * 0.03,
                  bottom: SizeConfig.height * 0.01,
                ),
                child: Column(
                  children: [
                    FrostedGlassContainer(
                      child: Row(
                        children: [
                          CustomIconButton(
                            icon: Icons.arrow_back,
                            onPressed: () => context.popScreen(),
                          ),
                          SizedBox(width: SizeConfig.width * 0.03),
                          Text("Add Patient",
                              style: AppTextStyles.title20WhiteW500),
                        ],
                      ),
                    ),
                    SizedBox(height: SizeConfig.height * 0.02),
                    AddPatientFormFields(),
                    SizedBox(height: SizeConfig.height * 0.02),
                    BlocBuilder<AddPatientCubit, AddPatientState>(
                      builder: (context, state) {
                        return state is AddPatientLoading
                            ? const CustomCircularProgresIndecator()
                            : CustomElevatedButtonWithIcon(
                                title: "Add Patient",
                                onPressed: () {
                                  context
                                      .read<AddPatientCubit>()
                                      .addPatient();
                                },
                              );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
