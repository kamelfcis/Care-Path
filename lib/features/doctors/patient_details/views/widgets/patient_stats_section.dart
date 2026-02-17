import 'dart:ui';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PatientStatsSection extends StatelessWidget {
  const PatientStatsSection({super.key, required this.scans});
  final List<AnalysisResultModel> scans;

  @override
  Widget build(BuildContext context) {
    final w = SizeConfig.width;
    final h = SizeConfig.height;

    if (scans.isEmpty) return const SizedBox.shrink();

    // Compute stats
    final total = scans.length;
    final malignant = scans
        .where((s) =>
            s.predicatedLable.toLowerCase().contains('malignant') &&
            !s.predicatedLable.toLowerCase().contains('benign'))
        .length;
    final benign = scans
        .where((s) => s.predicatedLable.toLowerCase().contains('benign'))
        .length;
    final suspicious = scans
        .where((s) => s.predicatedLable.toLowerCase().contains('suspicious'))
        .length;
    final other = total - malignant - benign - suspicious;

    // Monthly scan counts (last 6 months)
    final now = DateTime.now();
    final monthlyData = <String, int>{};
    for (var i = 5; i >= 0; i--) {
      final month = DateTime(now.year, now.month - i, 1);
      final key = DateFormat('MMM').format(month);
      monthlyData[key] = 0;
    }
    for (final scan in scans) {
      if (scan.createdAt != null) {
        final key = DateFormat('MMM').format(scan.createdAt!);
        if (monthlyData.containsKey(key)) {
          monthlyData[key] = monthlyData[key]! + 1;
        }
      }
    }

    return Column(
      children: [
        // ========== Stats Overview Cards ==========
        _SectionHeader(title: "Overview", icon: Icons.analytics_rounded),
        SizedBox(height: h * 0.015),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: "Total Scans",
                value: total.toString(),
                icon: Icons.document_scanner_rounded,
                color: Colors.cyan.shade300,
              ),
            ),
            SizedBox(width: w * 0.025),
            Expanded(
              child: _StatCard(
                label: "Malignant",
                value: malignant.toString(),
                icon: Icons.warning_rounded,
                color: Colors.red.shade300,
              ),
            ),
          ],
        ),
        SizedBox(height: h * 0.012),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: "Benign",
                value: benign.toString(),
                icon: Icons.check_circle_rounded,
                color: Colors.green.shade300,
              ),
            ),
            SizedBox(width: w * 0.025),
            Expanded(
              child: _StatCard(
                label: "Suspicious",
                value: suspicious.toString(),
                icon: Icons.help_rounded,
                color: Colors.orange.shade300,
              ),
            ),
          ],
        ),

        SizedBox(height: h * 0.03),

        // ========== Pie Chart ==========
        _SectionHeader(
            title: "Scan Distribution", icon: Icons.pie_chart_rounded),
        SizedBox(height: h * 0.015),
        _GlassCard(
          child: SizedBox(
            height: h * 0.28,
            child: _ScanPieChart(
              malignant: malignant,
              benign: benign,
              suspicious: suspicious,
              other: other,
              total: total,
            ),
          ),
        ),

        SizedBox(height: h * 0.03),

        // ========== Bar Chart (Monthly Timeline) ==========
        _SectionHeader(
            title: "Scans Timeline", icon: Icons.bar_chart_rounded),
        SizedBox(height: h * 0.015),
        _GlassCard(
          child: SizedBox(
            height: h * 0.26,
            child: _MonthlyBarChart(monthlyData: monthlyData),
          ),
        ),

        SizedBox(height: h * 0.03),

        // ========== Latest Result Highlight ==========
        _SectionHeader(
            title: "Latest Result", icon: Icons.new_releases_rounded),
        SizedBox(height: h * 0.015),
        _LatestResultCard(scan: scans.first),

        SizedBox(height: h * 0.025),
      ],
    );
  }
}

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
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withOpacity(0.95),
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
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
                      style: TextStyle(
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
        _PieEntry("Malignant", malignant, Colors.red.shade300),
      if (benign > 0) _PieEntry("Benign", benign, Colors.green.shade300),
      if (suspicious > 0)
        _PieEntry("Suspicious", suspicious, Colors.orange.shade300),
      if (other > 0) _PieEntry("Other", other, Colors.cyan.shade300),
    ];

    if (dataEntries.isEmpty) {
      dataEntries.add(_PieEntry("No Data", 1, Colors.grey.shade400));
    }

    return Row(
      children: [
        // Pie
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
        // Legend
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
                              "${e.label} (${e.value})",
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
    final maxY = entries.fold<int>(0, (max, e) => e.value > max ? e.value : max);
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
            border: Border.all(
                color: statusColor.withOpacity(0.35), width: 1),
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
              // Status icon
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: statusColor.withOpacity(0.4)),
                ),
                child: Icon(statusIcon, color: statusColor, size: 28),
              ),
              SizedBox(width: SizeConfig.width * 0.04),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      scan.predicatedLable,
                      style: TextStyle(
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
            ],
          ),
        ),
      ),
    );
  }
}

