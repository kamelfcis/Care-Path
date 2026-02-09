import 'package:detect_ovarian_cancer/core/helper/launch_link.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/custom_patient_option_button.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/custom_vertical_divider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PatientActions extends StatelessWidget {
  const PatientActions({
    super.key,
    required this.patient,
  });
  final PatientModel patient;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        color: AppColors.kPrimaryContainerColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CustomPatientOptionButton(
            icon: Icons.edit,
            onPressed: () {},
          ),
          CustomVerticalDivider(),
          CustomPatientOptionButton(
            icon: Icons.call,
            onPressed: () {
              launchUrlSocialMedia(url: "tel:${patient.phoneNumber}");
            },
          ),
          CustomVerticalDivider(),
          CustomPatientOptionButton(
            icon: CupertinoIcons.chat_bubble,
            onPressed: () {},
          ),
          CustomVerticalDivider(),
          CustomPatientOptionButton(
            icon: Icons.delete,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
