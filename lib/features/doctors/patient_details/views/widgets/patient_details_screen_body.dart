import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/view_models/cubit/patient_scans_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patient_info_row.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patient_scans.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patients_action.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientDetailsScreenBody extends StatelessWidget {
  const PatientDetailsScreenBody({
    super.key,
    required this.patient,
  });
  final PatientModel patient;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PatientScansCubit(patientId: patient.id),
      child: GradientBody(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              top: SizeConfig.height * 0.02,
              left: SizeConfig.width * 0.03,
              right: SizeConfig.width * 0.03,
              bottom: SizeConfig.height * 0.01,
            ),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: SizeConfig.width * 0.15,
                        backgroundColor: AppColors.kPrimaryContainerColor,
                        child: Text(
                          patient.name.substring(0, 1).toUpperCase(),
                          style: AppTextStyles.title36WhiteW500,
                        ),
                      ),
                      SizedBox(height: SizeConfig.height * 0.035),
                      PatientActions(patient: patient),
                      SizedBox(height: SizeConfig.height * 0.035),
                      PatientInfoRow(
                        icon: Icons.numbers,
                        title: "ID",
                        value: patient.id.substring(0, 8),
                      ),
                      SizedBox(height: SizeConfig.height * 0.02),
                      PatientInfoRow(
                        icon: Icons.person,
                        title: "Name",
                        value: patient.name,
                      ),
                      SizedBox(height: SizeConfig.height * 0.02),
                      PatientInfoRow(
                        icon: Icons.email,
                        title: "Email",
                        value: patient.email,
                      ),
                      SizedBox(height: SizeConfig.height * 0.02),
                      PatientInfoRow(
                        icon: Icons.cake,
                        title: "Date of Birth",
                        value:
                            "${patient.dateOfBirth.day}/${patient.dateOfBirth.month}/${patient.dateOfBirth.year}",
                      ),
                      SizedBox(height: SizeConfig.height * 0.02),
                      PatientInfoRow(
                        icon: Icons.phone,
                        title: "Phone Number",
                        value: patient.phoneNumber,
                      ),
                      SizedBox(height: SizeConfig.height * 0.01),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.width * 0.3,
                          vertical: SizeConfig.height * 0.01,
                        ),
                        child: Divider(color: Colors.white, thickness: 0.5),
                      ),
                      SizedBox(height: SizeConfig.height * 0.01),
                      FrostedGlassContainer(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Scans", style: AppTextStyles.title20WhiteBold),
                            Icon(Icons.scatter_plot_outlined, color: Colors.white),
                          ],
                        ),
                      ),
                      SizedBox(height: SizeConfig.height * 0.02),
                    ],
                  ),
                ),
                PatientScansSliver(),
              ],
              ),
          ),
        ),
      ),
    );
  }
}

