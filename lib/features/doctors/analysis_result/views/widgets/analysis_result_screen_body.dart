import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/view_models/cubit/analysis_result_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/widgets/analysis_details.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/widgets/analysis_result_buttons.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/widgets/classification_section.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/widgets/header_section.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/widgets/recommendation_section.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:flutter/material.dart';

class AnalysisResultScreenBody extends StatelessWidget {
  const AnalysisResultScreenBody({
    super.key,
    required this.analysisResultModel,
  });
  final AnalysisResultModel analysisResultModel;
  @override
  Widget build(BuildContext context) {
    return GradientBody(
      child: BlocListener<AnalysisResultCubit, AnalysisResultState>(
        listener: (context, state) {
          if (state is SaveAnalysisResultSuccess) {
            context.popScreen();
            CustomQuickAlert.success(
              animationType: CustomQuickAlertAnimationType.scale,
              title: "Success",
              message: "Analysis result saved successfully",
            );
          }
          if (state is SaveAnalysisResultFailure) {
            CustomQuickAlert.error(
              animationType: CustomQuickAlertAnimationType.scale,
              title: "Error",
              message: state.message,
            );
          }
        },
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.03,
              vertical: SizeConfig.height * 0.01,
            ),
            child: Column(
              children: [
                HeaderSection(),
                SizedBox(height: SizeConfig.height * 0.02),
                ClassificationSection(
                  predicatedLable: analysisResultModel.predicatedLable,
                ),
                SizedBox(height: SizeConfig.height * 0.02),
                AnalysisDetails(),
                SizedBox(height: SizeConfig.height * 0.02),
                RecommendationSection(),
                SizedBox(height: SizeConfig.height * 0.02),
                AnalysisResultButtons()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
