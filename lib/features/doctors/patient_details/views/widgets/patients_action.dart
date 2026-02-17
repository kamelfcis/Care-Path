import 'package:detect_ovarian_cancer/core/helper/launch_link.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/custom_patient_option_button.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/custom_vertical_divider.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/edit_patient_modal_bottom_sheet_body.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PatientActions extends StatelessWidget {
  const PatientActions({
    super.key,
    required this.patient,
    this.onPatientUpdated,
  });
  final PatientModel patient;
  final void Function(PatientModel)? onPatientUpdated;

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
            onPressed: () => _openEditSheet(context),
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

  void _openEditSheet(BuildContext context) async {
    final result = await showModalBottomSheet<PatientModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return EditPatientModalBottomSheetBody(patient: patient);
      },
    );

    if (result != null && onPatientUpdated != null) {
      onPatientUpdated!(result);
    }
  }
}
