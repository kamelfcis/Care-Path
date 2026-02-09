import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/header_section.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/patients_list_view.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/search_and_filter.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';

class PatientsScreenBody extends StatelessWidget {
  const PatientsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GradientBody(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: SizeConfig.height * 0.02,
            left: SizeConfig.width * 0.03,
            right: SizeConfig.width * 0.03,
            bottom: SizeConfig.height * 0.01,
          ),
          child: Column(
            children: [
              HeaderSection(),
              SizedBox(height: SizeConfig.height * 0.02),
              SearchAndFilter(),
              SizedBox(height: SizeConfig.height * 0.03),
              PatientsListView(),
            ],
          ),
        ),
      ),
    );
  }
}
