import 'package:detect_ovarian_cancer/features/doctors/analysis_history/views/widgets/analysis_filter_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:detect_ovarian_cancer/core/constants/app_constants.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/view_models/cubit/analysis_history_cubit.dart';

class FilterHistoryResults extends StatelessWidget {
  const FilterHistoryResults({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<AnalysisHistoryCubit>();
    final filters = AppConstants.filterHistoryResultList;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: SizeConfig.height * 0.06,
          child: ListView.builder(
            itemCount: filters.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final isSelected = cubit.selectedFilterIndex == index;
              return GestureDetector(
                onTap: () => cubit.filterByDate(index: index),
                child: AnalysisFilterCard(
                  isSelected: isSelected,
                  title: filters[index],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

