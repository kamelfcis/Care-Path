
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/views/widgets/filter_history_results.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/views/widgets/header_section.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/views/widgets/history_results_list_view.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';

class AnalysisHistoryScreenBody extends StatelessWidget {
  const AnalysisHistoryScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientBody(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.03,
            vertical: SizeConfig.height * 0.01,
          ),
          child: Column(children: [
            HeaderSection(),
            SizedBox(height: SizeConfig.height * 0.015),
            FilterHistoryResults(),
            SizedBox(height: SizeConfig.height * 0.025),
            HistoryResultsListView()
          ]),
        ),
      ),
    );
  }
}
