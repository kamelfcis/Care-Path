import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patient_scan_list_tile.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:flutter/material.dart';

class PatientScansSliverList extends StatelessWidget {
  const PatientScansSliverList({super.key, required this.scans});

  final List<AnalysisResultModel> scans;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => GestureDetector(
          onTap: () => context.pushScreen(
            RouteNames.analysisResultDetailsScreen,
            arguments: scans[index].toJson(),
          ),
          child: PatientScanListTile(
            key: ValueKey(scans[index].id),
            scan: scans[index],
          ),
        ),
        childCount: scans.length,
      ),
    );
  }
}
