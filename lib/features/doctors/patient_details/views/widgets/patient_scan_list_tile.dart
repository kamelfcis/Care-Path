import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PatientScanListTile extends StatelessWidget {
  const PatientScanListTile({
    super.key,
    required this.scan,
  });

  final AnalysisResultModel scan;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        bottom: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        color: AppColors.kPrimaryContainerColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.05,
          vertical: SizeConfig.height * 0.005,
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: SizeConfig.width * 0.05,
          color: Colors.white,
        ),
        title: Text(
          scan.predicatedLable,
          style: AppTextStyles.title18WhiteW500,
        ),
        subtitle: Text(
          DateFormat("dd/MM/yyyy").format(scan.createdAt!),
          style: AppTextStyles.title16White70,
        ),
      ),
    );
  }
}




