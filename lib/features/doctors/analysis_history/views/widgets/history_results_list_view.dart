import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/view_models/cubit/analysis_history_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/views/widgets/history_result_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/widgets/custom_failure_message.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HistoryResultsListView extends StatelessWidget {
  const HistoryResultsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocConsumer<AnalysisHistoryCubit, AnalysisHistoryState>(
        listener: (context, state) {
          if (state is ScanDeletedSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Row(
                  children: [
                    Icon(CupertinoIcons.checkmark_circle_fill,
                        color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text('Scan deleted successfully'),
                  ],
                ),
                backgroundColor: Colors.green.shade600,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.all(16),
                duration: const Duration(seconds: 2),
              ),
            );
          }
          if (state is ScanDeletedError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(CupertinoIcons.xmark_circle_fill,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text('Failed to delete: ${state.message}')),
                  ],
                ),
                backgroundColor: Colors.red.shade600,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.all(16),
                duration: const Duration(seconds: 3),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is AnalysisHistoryLoading) {
            return Center(
              child: LoadingAnimationWidget.threeArchedCircle(
                color: Colors.white,
                size: SizeConfig.width * 0.15,
              ),
            );
          }
          if (state is AnalysisHistoryError) {
            return CustomFailureMesage(errorMessage: state.message);
          }
          var analysisHistoryList =
              context.read<AnalysisHistoryCubit>().visibleScans;

          if (analysisHistoryList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.doc_text_search,
                      color: Colors.white.withOpacity(0.2), size: 56),
                  const SizedBox(height: 12),
                  Text(
                    'No scans found',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 16),
            itemCount: analysisHistoryList.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: SizeConfig.height * 0.015),
            itemBuilder: (context, index) {
              final scan = analysisHistoryList[index];
              return Dismissible(
                key: ValueKey(scan.id),
                direction: DismissDirection.endToStart,
                confirmDismiss: (direction) async {
                  return await _showSwipeDeleteConfirm(context);
                },
                onDismissed: (_) {
                  context.read<AnalysisHistoryCubit>().deleteScan(scan.id);
                },
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        Colors.red.shade400.withOpacity(0.0),
                        Colors.red.shade400.withOpacity(0.3),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(CupertinoIcons.trash_fill,
                          color: Colors.red.shade200, size: 24),
                      const SizedBox(height: 4),
                      Text(
                        'Delete',
                        style: TextStyle(
                          color: Colors.red.shade200,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                child: GestureDetector(
                  onTap: () => context.pushScreen(
                      RouteNames.analysisResultDetailsScreen,
                      arguments: scan.toJson()),
                  child: HistoryResultCard(
                    analysisResultModel: scan,
                    onDelete: () {
                      context
                          .read<AnalysisHistoryCubit>()
                          .deleteScan(scan.id);
                    },
                  ),
                ),
              )
                  .animate()
                  .fadeIn(
                    duration: 400.ms,
                    delay: Duration(milliseconds: index * 80),
                  )
                  .moveY(
                    begin: 20,
                    end: 0,
                    duration: 400.ms,
                    delay: Duration(milliseconds: index * 80),
                    curve: Curves.easeOut,
                  );
            },
          );
        },
      ),
    );
  }

  Future<bool?> _showSwipeDeleteConfirm(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F2557),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(CupertinoIcons.trash,
                  color: Colors.red.shade300, size: 20),
            ),
            const SizedBox(width: 12),
            const Text(
              'Delete Scan',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to delete this scan record? This action cannot be undone.',
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 14,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text(
              'Delete',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
