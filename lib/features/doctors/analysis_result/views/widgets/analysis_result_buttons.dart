import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/components/custom_circular_progress_indecator.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevated_button.dart';
import 'package:detect_ovarian_cancer/core/components/custom_elevavted_button_with_title.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/view_models/cubit/analysis_result_cubit.dart';

class AnalysisResultButtons extends StatelessWidget {
  const AnalysisResultButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: BlocBuilder<AnalysisResultCubit, AnalysisResultState>(
            buildWhen: (previous, current) =>
                current is SaveAnalysisResultFailure ||
                current is SaveAnalysisResultSuccess ||
                current is SaveAnalysisResultLoading,
            builder: (context, state) {
              return state is SaveAnalysisResultLoading
                  ? const CustomCircularProgresIndecator()
                  : CustomElevatedButton(
                      name: "Save To History",
                      onPressed: () async {
                        await context
                            .read<AnalysisResultCubit>()
                            .saveResultToHistory();
                      },
                      forgroundColor: Colors.white,
                      textStyle: AppTextStyles.title18WhiteW500,
                      backgroundColor: Colors.transparent,
                      height: SizeConfig.height * 0.075,
                      width: double.infinity,
                    );
            },
          ),
        ),
        SizedBox(width: SizeConfig.width * 0.03),
        Expanded(
          child: CustomElevatedButtonWithIcon(
            title: "New Analysis",
            onPressed: () {
              context.pushReplacementScreen(RouteNames.scanScreen);
            },
          ),
        ),
      ],
    );
  }
}
