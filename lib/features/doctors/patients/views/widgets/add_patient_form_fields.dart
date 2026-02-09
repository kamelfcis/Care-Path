import 'package:detect_ovarian_cancer/core/components/custom_text_form_field_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/add_patient/add_patient_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/select_patient_date_of_birth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPatientFormFields extends StatelessWidget {
  const AddPatientFormFields({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<AddPatientCubit>();
    return Expanded(
      child: SingleChildScrollView(
        child: Form(
          key: cubit.formKey,
          child: Column(
            children: [
              FrostedGlassContainer(
                child: Column(
                  children: [
                    CustomTextFormFieldWithTitle(
                      title: "Full Name",
                      hintText: "enter patient full name",
                      prefixIcon: Icons.person,
                      controller: cubit.fullNameController,
                    ),
                    SizedBox(height: SizeConfig.height * 0.015),
                    SelectPatientDateOfBirth(),
                    SizedBox(height: SizeConfig.height * 0.015),
                    CustomTextFormFieldWithTitle(
                      title: "Phone Number",
                      hintText: "+1 123 456 7890",
                      keyboardType: TextInputType.phone,
                      prefixIcon: Icons.phone,
                      controller: cubit.phoneController,
                    ),
                    SizedBox(height: SizeConfig.height * 0.015),
                    CustomTextFormFieldWithTitle(
                      title: "email",
                      hintText: "patient@example.com",
                      prefixIcon: Icons.email,
                      controller: cubit.emailController,
                    ),
                  ],
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.02),
              FrostedGlassContainer(
                child: CustomTextFormFieldWithTitle(
                  title: "Notes",
                  hintText: "enter patient notes here",
                  maxLines: 3,
                  enableValidator: false,
                  prefixIcon: Icons.note_add_sharp,
                  controller: cubit.notesController,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
