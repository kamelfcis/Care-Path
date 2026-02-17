import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/models/patient_model.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/view_models/cubit/patient_scans_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patient_stats_section.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/widgets/patients_action.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class PatientDetailsScreenBody extends StatelessWidget {
  const PatientDetailsScreenBody({
    super.key,
    required this.patient,
    this.onPatientUpdated,
  });
  final PatientModel patient;
  final void Function(PatientModel)? onPatientUpdated;

  @override
  Widget build(BuildContext context) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;

    return BlocProvider(
      create: (context) => PatientScansCubit(patientId: patient.id),
      child: GradientBody(
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ══════════ Back button ══════════
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: h * 0.015,
                    left: w * 0.03,
                    right: w * 0.03,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.2)),
                          ),
                          child: Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Patient Details",
                          style: AppTextStyles.title20WhiteBold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ══════════ Profile Header Card ══════════
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * 0.03,
                    vertical: h * 0.02,
                  ),
                  child: _ProfileHeaderCard(
                    patient: patient,
                    onPatientUpdated: onPatientUpdated,
                  ),
                ),
              ),

              // ══════════ Quick Info Chips ══════════
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * 0.03),
                  child: _QuickInfoChips(patient: patient),
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: h * 0.025)),

              // ══════════ Statistics & Charts ══════════
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * 0.03),
                  child: BlocBuilder<PatientScansCubit, PatientScansState>(
                    builder: (context, state) {
                      if (state is GetPatientScansLoading) {
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: h * 0.05),
                            child:
                                LoadingAnimationWidget.threeArchedCircle(
                              color: Colors.white,
                              size: w * 0.12,
                            ),
                          ),
                        );
                      }
                      if (state is GetPatientScansFailure) {
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: h * 0.03),
                            child: Text(
                              state.message,
                              style: TextStyle(
                                  color: Colors.red.shade300, fontSize: 14),
                            ),
                          ),
                        );
                      }

                      final scans =
                          context.read<PatientScansCubit>().patientScans;

                      if (scans.isEmpty) {
                        return _EmptyScansMessage();
                      }

                      return Column(
                        children: [
                          // Stats + Charts
                          PatientStatsSection(scans: scans),

                          // Scans Header
                          _ScansSectionHeader(count: scans.length),
                          SizedBox(height: h * 0.015),
                        ],
                      );
                    },
                  ),
                ),
              ),

              // ══════════ Scans List (with thumbnails) ══════════
              BlocBuilder<PatientScansCubit, PatientScansState>(
                builder: (context, state) {
                  final scans =
                      context.read<PatientScansCubit>().patientScans;

                  if (state is GetPatientScansLoading ||
                      state is GetPatientScansFailure ||
                      scans.isEmpty) {
                    return const SliverToBoxAdapter(child: SizedBox.shrink());
                  }

                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: w * 0.03),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          return _ScanCard(
                            scan: scans[index],
                            index: index,
                          );
                        },
                        childCount: scans.length,
                      ),
                    ),
                  );
                },
              ),

              // Bottom spacing
              SliverToBoxAdapter(child: SizedBox(height: h * 0.04)),
            ],
          ),
        ),
      ),
    );
  }
}

// ──────────────────── Profile Header Card ────────────────────

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({
    required this.patient,
    this.onPatientUpdated,
  });
  final PatientModel patient;
  final void Function(PatientModel)? onPatientUpdated;

  @override
  Widget build(BuildContext context) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;
    final isOvarian = patient.type == 'ovarian';
    final typeColor =
        isOvarian ? Colors.blue.shade300 : Colors.pinkAccent.shade100;
    final typeLabel = isOvarian ? "Ovarian Cancer" : "Breast Cancer";
    final typeIcon =
        isOvarian ? Icons.medical_services_rounded : Icons.favorite_rounded;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: EdgeInsets.all(w * 0.045),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.18),
                Colors.white.withOpacity(0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(24),
            border:
                Border.all(color: Colors.white.withOpacity(0.25), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  // Avatar
                  Container(
                    width: w * 0.18,
                    height: w * 0.18,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          typeColor.withOpacity(0.4),
                          AppColors.kPrimaryContainerColor,
                        ],
                      ),
                      border: Border.all(
                          color: typeColor.withOpacity(0.5), width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: typeColor.withOpacity(0.2),
                          blurRadius: 12,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        patient.name.substring(0, 1).toUpperCase(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: w * 0.04),
                  // Name + type
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          patient.name,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.3,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: typeColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: typeColor.withOpacity(0.4)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(typeIcon, color: typeColor, size: 14),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  typeLabel,
                                  style: TextStyle(
                                    color: typeColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "ID: ${patient.id.substring(0, 8)}",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.45),
                            fontSize: 12,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: h * 0.018),
              // Action buttons
              PatientActions(
                patient: patient,
                onPatientUpdated: onPatientUpdated,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ──────────────────── Quick Info Chips ────────────────────

class _QuickInfoChips extends StatelessWidget {
  const _QuickInfoChips({required this.patient});
  final PatientModel patient;

  @override
  Widget build(BuildContext context) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;
    final age = DateTime.now().year - patient.dateOfBirth.year;
    final dobStr = DateFormat('dd MMM yyyy').format(patient.dateOfBirth);

    return Wrap(
      spacing: w * 0.02,
      runSpacing: h * 0.01,
      children: [
        _InfoChip(
          icon: Icons.cake_rounded,
          label: "$age yrs",
          sublabel: dobStr,
        ),
        _InfoChip(
          icon: Icons.phone_rounded,
          label: patient.phoneNumber,
        ),
        _InfoChip(
          icon: Icons.email_rounded,
          label: patient.email,
        ),
        if (patient.notes != null &&
            patient.notes!.isNotEmpty &&
            patient.notes != "No notes added.")
          _InfoChip(
            icon: Icons.note_rounded,
            label: patient.notes!,
          ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    this.sublabel,
  });
  final IconData icon;
  final String label;
  final String? sublabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white.withOpacity(0.6), size: 16),
          const SizedBox(width: 6),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (sublabel != null)
                  Text(
                    sublabel!,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.45),
                      fontSize: 10,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────── Empty Scans Message ────────────────────

class _EmptyScansMessage extends StatelessWidget {
  const _EmptyScansMessage();

  @override
  Widget build(BuildContext context) {
    final h = SizeConfig.height;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: h * 0.04),
        child: Column(
          children: [
            Icon(
              CupertinoIcons.doc_text_search,
              color: Colors.white.withOpacity(0.3),
              size: 52,
            ),
            const SizedBox(height: 12),
            Text(
              "No scans yet",
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Run a scan to see statistics and charts here",
              style: TextStyle(
                color: Colors.white.withOpacity(0.3),
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────── Scans Section Header ────────────────────

class _ScansSectionHeader extends StatelessWidget {
  const _ScansSectionHeader({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Icon(Icons.document_scanner_rounded,
              color: Colors.white.withOpacity(0.9), size: 18),
        ),
        const SizedBox(width: 10),
        Text(
          "All Scans",
          style: TextStyle(
            color: Colors.white.withOpacity(0.95),
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.cyan.shade300.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
            border:
                Border.all(color: Colors.cyan.shade300.withOpacity(0.3)),
          ),
          child: Text(
            "$count total",
            style: TextStyle(
              color: Colors.cyan.shade300,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ──────────────────── Scan Card (with Thumbnail) ────────────────────

class _ScanCard extends StatelessWidget {
  const _ScanCard({required this.scan, required this.index});
  final AnalysisResultModel scan;
  final int index;

  @override
  Widget build(BuildContext context) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;

    final label = scan.predicatedLable.toLowerCase();
    final Color statusColor;
    final IconData statusIcon;

    if (label.contains('malignant') && !label.contains('benign')) {
      statusColor = Colors.red.shade300;
      statusIcon = Icons.warning_rounded;
    } else if (label.contains('benign')) {
      statusColor = Colors.green.shade300;
      statusIcon = Icons.check_circle_rounded;
    } else if (label.contains('suspicious')) {
      statusColor = Colors.orange.shade300;
      statusIcon = Icons.help_rounded;
    } else {
      statusColor = Colors.cyan.shade300;
      statusIcon = Icons.info_rounded;
    }

    final dateStr = scan.createdAt != null
        ? DateFormat('dd MMM yyyy').format(scan.createdAt!)
        : 'Unknown';

    return Padding(
      padding: EdgeInsets.only(bottom: h * 0.012),
      child: GestureDetector(
        onTap: () => context.pushScreen(
          RouteNames.analysisResultDetailsScreen,
          arguments: scan.toJson(),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.12),
                    Colors.white.withOpacity(0.04),
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                    color: Colors.white.withOpacity(0.18), width: 1),
              ),
              child: Row(
                children: [
                  // Thumbnail
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(18),
                      bottomLeft: Radius.circular(18),
                    ),
                    child: SizedBox(
                      width: w * 0.22,
                      height: w * 0.22,
                      child: scan.scanImage != null &&
                              scan.scanImage!.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: scan.scanImage!,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: AppColors.kPrimaryContainerColor
                                    .withOpacity(0.5),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white.withOpacity(0.4),
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  Container(
                                color: AppColors.kPrimaryContainerColor
                                    .withOpacity(0.5),
                                child: Icon(CupertinoIcons.photo,
                                    color: Colors.white.withOpacity(0.3),
                                    size: 28),
                              ),
                            )
                          : Container(
                              color: AppColors.kPrimaryContainerColor
                                  .withOpacity(0.5),
                              child: Icon(CupertinoIcons.photo,
                                  color: Colors.white.withOpacity(0.3),
                                  size: 28),
                            ),
                    ),
                  ),

                  // Info
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * 0.035,
                        vertical: h * 0.012,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Label badge
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: statusColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color:
                                          statusColor.withOpacity(0.4)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(statusIcon,
                                        color: statusColor, size: 12),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        scan.predicatedLable,
                                        style: TextStyle(
                                          color: statusColor,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),

                          // Description preview
                          if (scan.predicatedDescription != null)
                            Text(
                              scan.predicatedDescription!,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.6),
                                fontSize: 11,
                                height: 1.3,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          const SizedBox(height: 6),

                          // Date + arrow
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.calendar_today_rounded,
                                      color:
                                          Colors.white.withOpacity(0.4),
                                      size: 12),
                                  const SizedBox(width: 4),
                                  Text(
                                    dateStr,
                                    style: TextStyle(
                                      color:
                                          Colors.white.withOpacity(0.4),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: Colors.white.withOpacity(0.3),
                                size: 14,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
