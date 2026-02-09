import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/view_models/cubit/analysis_result_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/widgets/analysis_result_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';

class AnalysisResultScreen extends StatelessWidget {
  const AnalysisResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    AnalysisResultModel analysisResultModel =
        AnalysisResultModel.fromJson(args);
    return Scaffold(
      body: BlocProvider(
        create: (context) => AnalysisResultCubit(
          analysisResultModel: analysisResultModel,
        ),
        child: AnalysisResultScreenBody(
          analysisResultModel: analysisResultModel,
        ),
      ),
    );
  }
}
