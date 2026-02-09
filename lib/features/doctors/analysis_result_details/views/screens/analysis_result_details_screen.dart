import 'package:detect_ovarian_cancer/features/doctors/analysis_result_details/views/widgets/analysis_result_details_screen_body.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:flutter/material.dart';

class AnalysisResultDetailsScreen extends StatelessWidget {
  const AnalysisResultDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final analysisResult = AnalysisResultModel.fromJson(args);

    return Scaffold(
      body: AnalysisResultDetailsScreenBody(analysisResult: analysisResult),
    );
  }
}

