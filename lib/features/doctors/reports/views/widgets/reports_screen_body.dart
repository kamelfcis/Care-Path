import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/constants/app_constants.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/reports/view_models/reports_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class ReportsScreenBody extends StatelessWidget {
  const ReportsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ReportsCubit>();
    final scanType = cubit.scanTypeFilter;
    final isBreast = scanType?.toLowerCase() == 'breast';
    final accentColor =
        isBreast ? Colors.pinkAccent.shade100 : Colors.cyan.shade300;
    final typeLabel = isBreast ? 'Breast' : 'Ovarian';
    final typeIcon =
        isBreast ? Icons.favorite_rounded : Icons.medical_services_rounded;

    return GradientBody(
      child: SafeArea(
        child: Column(
          children: [
            // ─── Header ───
            _buildHeader(context, typeLabel, typeIcon, accentColor),

            // ─── Content ───
            Expanded(
              child: BlocBuilder<ReportsCubit, ReportsState>(
                builder: (context, state) {
                  if (state is ReportsLoading) {
                    return Center(
                      child: LoadingAnimationWidget.threeArchedCircle(
                        color: Colors.white,
                        size: SizeConfig.width * 0.15,
                      ),
                    );
                  }
                  if (state is ReportsError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline_rounded,
                                color: Colors.red.shade300, size: 48),
                            const SizedBox(height: 16),
                            Text(
                              'Failed to load reports',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              state.message,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.5),
                                fontSize: 13,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: () => cubit.fetchReports(),
                              icon: const Icon(Icons.refresh_rounded, size: 18),
                              label: const Text('Retry'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: accentColor.withOpacity(0.3),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return _buildReportsContent(context, cubit, accentColor);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
      BuildContext context, String typeLabel, IconData typeIcon, Color accent) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.04,
        vertical: h * 0.01,
      ),
      child: Row(
        children: [
          // Back button
          GestureDetector(
            onTap: () => context.popScreen(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.15)),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 18),
            ),
          ),
          SizedBox(width: w * 0.03),
          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$typeLabel Reports',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Analytics & Scan Results',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // Type badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accent.withOpacity(0.4), accent.withOpacity(0.15)],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: accent.withOpacity(0.5)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(typeIcon, color: accent, size: 16),
                const SizedBox(width: 6),
                Text(
                  typeLabel,
                  style: TextStyle(
                    color: accent,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms)
        .moveY(begin: -15, end: 0, duration: 500.ms);
  }

  Widget _buildReportsContent(
      BuildContext context, ReportsCubit cubit, Color accentColor) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: w * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: h * 0.02),

          // ─── Time Filter Chips ───
          _buildTimeFilters(context, cubit, accentColor),

          SizedBox(height: h * 0.025),

          // ─── Summary Stats ───
          _SectionHeader(title: 'Overview', icon: Icons.analytics_rounded)
              .animate()
              .fadeIn(duration: 500.ms, delay: 100.ms)
              .moveX(begin: -15, end: 0),
          SizedBox(height: h * 0.015),
          _buildStatsGrid(cubit),

          SizedBox(height: h * 0.03),

          // ─── Pie Chart ───
          if (cubit.totalScans > 0) ...[
            _SectionHeader(
                    title: 'Scan Distribution', icon: Icons.pie_chart_rounded)
                .animate()
                .fadeIn(duration: 500.ms, delay: 200.ms)
                .moveX(begin: -15, end: 0),
            SizedBox(height: h * 0.015),
            _GlassCard(
              child: SizedBox(
                height: h * 0.28,
                child: _ScanPieChart(
                  malignant: cubit.malignantCount,
                  benign: cubit.benignCount,
                  suspicious: cubit.suspiciousCount,
                  other: cubit.otherCount,
                  total: cubit.totalScans,
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 600.ms, delay: 250.ms)
                .scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),

            SizedBox(height: h * 0.03),

            // ─── Bar Chart ───
            _SectionHeader(
                    title: 'Scans Timeline', icon: Icons.bar_chart_rounded)
                .animate()
                .fadeIn(duration: 500.ms, delay: 300.ms)
                .moveX(begin: -15, end: 0),
            SizedBox(height: h * 0.015),
            _GlassCard(
              child: SizedBox(
                height: h * 0.26,
                child: _MonthlyBarChart(monthlyData: cubit.monthlyData),
              ),
            )
                .animate()
                .fadeIn(duration: 600.ms, delay: 350.ms)
                .scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),

            SizedBox(height: h * 0.03),

            // ─── Latest Result ───
            if (cubit.visibleScans.isNotEmpty) ...[
              _SectionHeader(
                      title: 'Latest Result', icon: Icons.new_releases_rounded)
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 400.ms)
                  .moveX(begin: -15, end: 0),
              SizedBox(height: h * 0.015),
              GestureDetector(
                onTap: () => context.pushScreen(
                  RouteNames.analysisResultDetailsScreen,
                  arguments: cubit.visibleScans.first.toJson(),
                ),
                child: _LatestResultCard(scan: cubit.visibleScans.first),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 450.ms)
                  .moveY(begin: 15, end: 0),
            ],

            SizedBox(height: h * 0.03),
          ],

          // ─── All Scan Results List ───
          _SectionHeader(
                  title: 'All Scan Results (${cubit.visibleScans.length})',
                  icon: Icons.list_alt_rounded)
              .animate()
              .fadeIn(duration: 500.ms, delay: 500.ms)
              .moveX(begin: -15, end: 0),
          SizedBox(height: h * 0.015),

          if (cubit.visibleScans.isEmpty)
            _buildEmptyState()
          else
            ...List.generate(cubit.visibleScans.length, (index) {
              final scan = cubit.visibleScans[index];
              return Padding(
                padding: EdgeInsets.only(bottom: h * 0.015),
                child: GestureDetector(
                  onTap: () => context.pushScreen(
                    RouteNames.analysisResultDetailsScreen,
                    arguments: scan.toJson(),
                  ),
                  child: _ScanResultCard(scan: scan),
                ),
              )
                  .animate()
                  .fadeIn(
                    duration: 400.ms,
                    delay: Duration(milliseconds: 550 + index * 60),
                  )
                  .moveY(begin: 20, end: 0, duration: 400.ms);
            }),

          SizedBox(height: h * 0.05),
        ],
      ),
    );
  }

  Widget _buildTimeFilters(
      BuildContext context, ReportsCubit cubit, Color accentColor) {
    final filters = AppConstants.filterHistoryResultList;

    return SizedBox(
      height: SizeConfig.height * 0.05,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final isSelected = cubit.selectedFilterIndex == index;
          return GestureDetector(
            onTap: () => cubit.filterByDate(index: index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(
                        colors: [
                          accentColor.withOpacity(0.4),
                          accentColor.withOpacity(0.15),
                        ],
                      )
                    : null,
                color: isSelected ? null : Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected
                      ? accentColor.withOpacity(0.6)
                      : Colors.white.withOpacity(0.12),
                  width: isSelected ? 1.5 : 1,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: accentColor.withOpacity(0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : null,
              ),
              child: Text(
                filters[index],
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : Colors.white.withOpacity(0.55),
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          );
        },
      ),
    ).animate().fadeIn(duration: 500.ms, delay: 50.ms).moveY(begin: 10, end: 0);
  }

  Widget _buildStatsGrid(ReportsCubit cubit) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Total Scans',
                value: cubit.totalScans.toString(),
                icon: Icons.document_scanner_rounded,
                color: Colors.cyan.shade300,
              ),
            ),
            SizedBox(width: w * 0.025),
            Expanded(
              child: _StatCard(
                label: 'Malignant',
                value: cubit.malignantCount.toString(),
                icon: Icons.warning_rounded,
                color: Colors.red.shade300,
              ),
            ),
          ],
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: 150.ms)
            .moveY(begin: 15, end: 0),
        SizedBox(height: h * 0.012),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Benign',
                value: cubit.benignCount.toString(),
                icon: Icons.check_circle_rounded,
                color: Colors.green.shade300,
              ),
            ),
            SizedBox(width: w * 0.025),
            Expanded(
              child: _StatCard(
                label: 'Suspicious',
                value: cubit.suspiciousCount.toString(),
                icon: Icons.help_rounded,
                color: Colors.orange.shade300,
              ),
            ),
          ],
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: 200.ms)
            .moveY(begin: 15, end: 0),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.06),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Icon(
                CupertinoIcons.doc_text_search,
                color: Colors.white.withOpacity(0.2),
                size: 48,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'No scan results found',
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Scan results will appear here after\nperforming analysis on patient scans.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withOpacity(0.35),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 600.ms, delay: 550.ms).scale(
        begin: const Offset(0.9, 0.9), end: const Offset(1, 1));
  }
}

// ══════════════════════════════════════════════════════════
//  Reusable Sub-Widgets
// ══════════════════════════════════════════════════════════

// ──────────────────── Section Header ────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon});
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
            border:
                Border.all(color: Colors.white.withOpacity(0.2), width: 1),
          ),
          child: Icon(icon, color: Colors.white.withOpacity(0.9), size: 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.95),
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }
}

// ──────────────────── Glass Card ────────────────────

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(SizeConfig.width * 0.04),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.15),
                Colors.white.withOpacity(0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border:
                Border.all(color: Colors.white.withOpacity(0.25), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

// ──────────────────── Stat Card ────────────────────

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.04,
            vertical: h * 0.018,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.2),
                color.withOpacity(0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withOpacity(0.35), width: 1),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.1),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: color.withOpacity(0.3)),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              SizedBox(width: w * 0.03),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      label,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.65),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ──────────────────── Pie Chart ────────────────────

class _ScanPieChart extends StatelessWidget {
  const _ScanPieChart({
    required this.malignant,
    required this.benign,
    required this.suspicious,
    required this.other,
    required this.total,
  });
  final int malignant, benign, suspicious, other, total;

  @override
  Widget build(BuildContext context) {
    final h = SizeConfig.height;

    final dataEntries = <_PieEntry>[
      if (malignant > 0)
        _PieEntry('Malignant', malignant, Colors.red.shade300),
      if (benign > 0) _PieEntry('Benign', benign, Colors.green.shade300),
      if (suspicious > 0)
        _PieEntry('Suspicious', suspicious, Colors.orange.shade300),
      if (other > 0) _PieEntry('Other', other, Colors.cyan.shade300),
    ];

    if (dataEntries.isEmpty) {
      dataEntries.add(_PieEntry('No Data', 1, Colors.grey.shade400));
    }

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: PieChart(
            PieChartData(
              sectionsSpace: 3,
              centerSpaceRadius: h * 0.04,
              sections: dataEntries
                  .map(
                    (e) => PieChartSectionData(
                      color: e.color,
                      value: e.value.toDouble(),
                      title:
                          '${((e.value / total) * 100).toStringAsFixed(0)}%',
                      radius: h * 0.065,
                      titleStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      titlePositionPercentageOffset: 0.55,
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: dataEntries
                .map((e) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: e.color,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${e.label} (${e.value})',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _PieEntry {
  final String label;
  final int value;
  final Color color;
  _PieEntry(this.label, this.value, this.color);
}

// ──────────────────── Monthly Bar Chart ────────────────────

class _MonthlyBarChart extends StatelessWidget {
  const _MonthlyBarChart({required this.monthlyData});
  final Map<String, int> monthlyData;

  @override
  Widget build(BuildContext context) {
    final entries = monthlyData.entries.toList();
    final maxY =
        entries.fold<int>(0, (max, e) => e.value > max ? e.value : max);
    final topY = (maxY + 2).toDouble();

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: topY,
        minY: 0,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              return BarTooltipItem(
                '${entries[group.x.toInt()].key}\n${rod.toY.toInt()} scans',
                const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: 1,
              getTitlesWidget: (value, meta) {
                if (value == value.roundToDouble() && value >= 0) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Text(
                      value.toInt().toString(),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 11,
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx >= 0 && idx < entries.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      entries[idx].key,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 1,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.white.withOpacity(0.07),
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(entries.length, (i) {
          final value = entries[i].value.toDouble();
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: value,
                width: 18,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(6)),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    AppColors.kPrimaryButtonColor.withOpacity(0.7),
                    Colors.cyan.shade300,
                  ],
                ),
                backDrawRodData: BackgroundBarChartRodData(
                  show: true,
                  toY: topY,
                  color: Colors.white.withOpacity(0.04),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

// ──────────────────── Latest Result Card ────────────────────

class _LatestResultCard extends StatelessWidget {
  const _LatestResultCard({required this.scan});
  final AnalysisResultModel scan;

  @override
  Widget build(BuildContext context) {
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
        ? DateFormat('dd MMM yyyy, hh:mm a').format(scan.createdAt!)
        : 'Unknown date';

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(SizeConfig.width * 0.04),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                statusColor.withOpacity(0.18),
                statusColor.withOpacity(0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border:
                Border.all(color: statusColor.withOpacity(0.35), width: 1),
            boxShadow: [
              BoxShadow(
                color: statusColor.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              // Scan image or status icon
              _buildImageOrIcon(statusColor, statusIcon),
              SizedBox(width: SizeConfig.width * 0.04),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                        border:
                            Border.all(color: statusColor.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star_rounded,
                              color: statusColor, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            'LATEST',
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      scan.predicatedLable,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    if (scan.predicatedDescription != null &&
                        scan.predicatedDescription!.isNotEmpty)
                      Text(
                        scan.predicatedDescription!,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.65),
                          fontSize: 12,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.access_time_rounded,
                            color: Colors.white.withOpacity(0.45), size: 13),
                        const SizedBox(width: 4),
                        Text(
                          dateStr,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.45),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(CupertinoIcons.chevron_right,
                  color: Colors.white.withOpacity(0.3), size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageOrIcon(Color statusColor, IconData statusIcon) {
    final hasImage =
        scan.scanImage != null && scan.scanImage!.isNotEmpty;

    if (hasImage) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: statusColor.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: CachedNetworkImage(
            imageUrl: scan.scanImage!,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              width: 64,
              height: 64,
              color: statusColor.withOpacity(0.1),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: statusColor,
                  ),
                ),
              ),
            ),
            errorWidget: (context, url, error) => _iconFallback(statusColor, statusIcon),
          ),
        ),
      );
    }
    return _iconFallback(statusColor, statusIcon);
  }

  Widget _iconFallback(Color statusColor, IconData statusIcon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.2),
        shape: BoxShape.circle,
        border: Border.all(color: statusColor.withOpacity(0.4)),
      ),
      child: Icon(statusIcon, color: statusColor, size: 28),
    );
  }
}

// ──────────────────── Scan Result Card (List Item) ────────────────────

class _ScanResultCard extends StatelessWidget {
  const _ScanResultCard({required this.scan});
  final AnalysisResultModel scan;

  @override
  Widget build(BuildContext context) {
    final label = scan.predicatedLable.toLowerCase();
    final Color statusColor;
    final IconData statusIcon;

    if (label.contains('malignant') && !label.contains('benign')) {
      statusColor = Colors.red.shade300;
      statusIcon = CupertinoIcons.exclamationmark_triangle_fill;
    } else if (label.contains('benign')) {
      statusColor = Colors.green.shade300;
      statusIcon = CupertinoIcons.checkmark_seal_fill;
    } else if (label.contains('suspicious')) {
      statusColor = Colors.orange.shade300;
      statusIcon = CupertinoIcons.question_circle_fill;
    } else {
      statusColor = Colors.cyan.shade200;
      statusIcon = CupertinoIcons.doc_text_search;
    }

    final hasImage =
        scan.scanImage != null && scan.scanImage!.isNotEmpty;
    final timeAgo = _getTimeAgo(scan.createdAt);

    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.04),
          ],
        ),
        border: Border.all(
          color: Colors.white.withOpacity(0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(SizeConfig.width * 0.04),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thumbnail
                _buildThumbnail(hasImage, statusColor, statusIcon),
                SizedBox(width: SizeConfig.width * 0.035),
                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Label badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(statusIcon, color: statusColor, size: 14),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                scan.predicatedLable,
                                style: TextStyle(
                                  color: statusColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Description
                      if (scan.predicatedDescription != null &&
                          scan.predicatedDescription!.isNotEmpty) ...[
                        Text(
                          scan.predicatedDescription!,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 12,
                            height: 1.4,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                      ],
                      // Patient + time chips
                      Row(
                        children: [
                          if (scan.patientId != null &&
                              scan.patientId!.isNotEmpty)
                            _buildInfoChip(
                              icon: CupertinoIcons.person_fill,
                              text:
                                  '#${scan.patientId!.substring(0, scan.patientId!.length >= 5 ? 5 : scan.patientId!.length)}',
                            ),
                          if (scan.patientId != null &&
                              scan.patientId!.isNotEmpty)
                            const SizedBox(width: 8),
                          _buildInfoChip(
                            icon: CupertinoIcons.clock_fill,
                            text: timeAgo,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Bottom date strip
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              border: Border(
                top: BorderSide(color: Colors.white.withOpacity(0.06)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(CupertinoIcons.calendar,
                        color: Colors.white.withOpacity(0.4), size: 13),
                    const SizedBox(width: 5),
                    Text(
                      scan.createdAt != null
                          ? DateFormat('MMM dd, yyyy – hh:mm a')
                              .format(scan.createdAt!)
                          : 'Unknown date',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'View Details',
                      style: TextStyle(
                        color: Colors.cyan.shade200.withOpacity(0.7),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Icon(
                      CupertinoIcons.chevron_right,
                      color: Colors.cyan.shade200.withOpacity(0.7),
                      size: 12,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThumbnail(bool hasImage, Color statusColor, IconData statusIcon) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: hasImage
            ? CachedNetworkImage(
                imageUrl: scan.scanImage!,
                width: SizeConfig.width * 0.2,
                height: SizeConfig.width * 0.2,
                fit: BoxFit.cover,
                placeholder: (context, url) => _placeholderBox(statusColor, statusIcon),
                errorWidget: (context, url, error) =>
                    _placeholderBox(statusColor, statusIcon),
              )
            : _placeholderBox(statusColor, statusIcon),
      ),
    );
  }

  Widget _placeholderBox(Color statusColor, IconData statusIcon) {
    return Container(
      width: SizeConfig.width * 0.2,
      height: SizeConfig.width * 0.2,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            statusColor.withOpacity(0.12),
            statusColor.withOpacity(0.04),
          ],
        ),
      ),
      child: Icon(statusIcon, color: statusColor.withOpacity(0.5), size: 28),
    );
  }

  Widget _buildInfoChip({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white.withOpacity(0.45), size: 12),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: Colors.white.withOpacity(0.55),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime? date) {
    if (date == null) return 'Unknown';
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    return DateFormat.yMMMd().format(date);
  }
}





