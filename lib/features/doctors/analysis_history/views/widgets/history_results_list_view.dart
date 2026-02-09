import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/view_models/cubit/analysis_history_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/views/widgets/history_result_card.dart';
import 'package:flutter/material.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/custom_failure_message.dart';

class HistoryResultsListView extends StatelessWidget {
  const HistoryResultsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<AnalysisHistoryCubit, AnalysisHistoryState>(
        builder: (context, state) {
          if (state is AnalysisHistoryLoading) {
            return LoadingAnimationWidget.threeArchedCircle(
              color: Colors.white,
              size: SizeConfig.width * 0.15,
            );
          }
          if (state is AnalysisHistoryError) {
            return CustomFailureMesage(errorMessage: state.message);
          }
          var analysisHistoryList =
              context.read<AnalysisHistoryCubit>().visibleScans;
          return ListView.separated(
            itemCount: analysisHistoryList.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: SizeConfig.height * 0.02),
            itemBuilder: (context, index) => GestureDetector(
              onTap: () => context.pushScreen(
                  RouteNames.analysisResultDetailsScreen,
                  arguments: analysisHistoryList[index].toJson()),
              child: HistoryResultCard(
                analysisResultModel: analysisHistoryList[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
