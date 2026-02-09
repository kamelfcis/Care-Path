import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:flutter/material.dart';

class PatientListTile extends StatelessWidget {
  const PatientListTile({
    super.key,
    required this.patientModel,
  });
  final PatientModel patientModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: SizeConfig.height * 0.015,
      ),
      child: FrostedGlassContainer(
        hpadding: SizeConfig.width * 0.00,
        vpadding: SizeConfig.height * 0.005,
        child: ListTile(
          onTap: () {
            context.pushScreen(
              RouteNames.patientDetailsScreen,
              arguments: patientModel.toJson(),
            );
          },
          leading: CircleAvatar(
            radius: SizeConfig.width * 0.07,
            backgroundColor: AppColors.kPrimaryColor,
            child: Text(patientModel.name.substring(0, 1),
                style: AppTextStyles.title20WhiteW500),
          ),
          title: Text(patientModel.name, style: AppTextStyles.title18WhiteW500),
          subtitle: Text(patientModel.phoneNumber,
              style: AppTextStyles.title16White70),
        ),
      ),
    );
  }
}
