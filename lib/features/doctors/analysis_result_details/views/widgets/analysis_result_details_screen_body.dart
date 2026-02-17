import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnalysisResultDetailsScreenBody extends StatelessWidget {
  const AnalysisResultDetailsScreenBody({
    super.key,
    required this.analysisResult,
  });

  final AnalysisResultModel analysisResult;

  // Color-coded label styling
  _DetailStyle get _detailStyle {
    final label = analysisResult.predicatedLable.toLowerCase();
    if (label.contains('malignant') || label.contains('high risk') || label.contains('cancer')) {
      return _DetailStyle(
        color: Colors.red.shade300,
        bgColor: Colors.red.withOpacity(0.12),
        borderColor: Colors.red.withOpacity(0.25),
        icon: CupertinoIcons.exclamationmark_triangle_fill,
        severity: 'High Risk',
      );
    } else if (label.contains('suspicious') || label.contains('uncertain') || label.contains('borderline')) {
      return _DetailStyle(
        color: Colors.orange.shade300,
        bgColor: Colors.orange.withOpacity(0.12),
        borderColor: Colors.orange.withOpacity(0.25),
        icon: CupertinoIcons.question_circle_fill,
        severity: 'Moderate Risk',
      );
    } else if (label.contains('benign') || label.contains('normal') || label.contains('healthy')) {
      return _DetailStyle(
        color: Colors.green.shade300,
        bgColor: Colors.green.withOpacity(0.12),
        borderColor: Colors.green.withOpacity(0.25),
        icon: CupertinoIcons.checkmark_seal_fill,
        severity: 'Low Risk',
      );
    }
    return _DetailStyle(
      color: Colors.cyan.shade200,
      bgColor: Colors.cyan.withOpacity(0.12),
      borderColor: Colors.cyan.withOpacity(0.25),
      icon: CupertinoIcons.doc_text_search,
      severity: 'Under Review',
    );
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenWidth = mq.size.width;
    final screenHeight = mq.size.height;
    final style = _detailStyle;
    final hasImage = analysisResult.scanImage != null &&
        analysisResult.scanImage!.isNotEmpty;

    return GradientBody(
      child: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(context, screenWidth)
                .animate()
                .fadeIn(duration: 400.ms)
                .moveY(begin: -10, end: 0),

            Expanded(
        child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: screenHeight * 0.015),

                    // Hero scan image
                    if (hasImage)
                      _buildHeroImage(context, screenWidth, screenHeight)
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 100.ms)
                          .scaleXY(begin: 0.97, end: 1.0, duration: 500.ms, delay: 100.ms),
                    if (hasImage) SizedBox(height: screenHeight * 0.02),

                    // Classification card
                    _buildClassificationCard(style, screenWidth)
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 200.ms)
                        .moveX(begin: -20, end: 0, duration: 500.ms, delay: 200.ms),

                    SizedBox(height: screenHeight * 0.018),

                    // AI Analysis
                    _buildAnalysisSection(screenWidth, screenHeight)
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 350.ms)
                        .moveY(begin: 15, end: 0, duration: 500.ms, delay: 350.ms),

                    SizedBox(height: screenHeight * 0.018),

                    // Details grid
                    _buildDetailsGrid(style, screenWidth, screenHeight)
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 500.ms)
                        .moveY(begin: 15, end: 0, duration: 500.ms, delay: 500.ms),

                    SizedBox(height: screenHeight * 0.018),

                    // Recommendation
                    _buildRecommendation(screenWidth)
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 650.ms)
                        .moveY(begin: 15, end: 0, duration: 500.ms, delay: 650.ms),

                    SizedBox(height: screenHeight * 0.04),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double screenWidth) {
    return Padding(
          padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: 10,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.popScreen(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.12)),
              ),
              child: Icon(
                CupertinoIcons.back,
                color: Colors.white.withOpacity(0.9),
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Scan Details',
                  style: AppTextStyles.title20WhiteBold.copyWith(fontSize: 20),
                ),
                const SizedBox(height: 2),
                Text(
                  analysisResult.createdAt != null
                      ? DateFormat('MMM dd, yyyy – hh:mm a')
                          .format(analysisResult.createdAt!)
                      : 'Date not available',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.45),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          // ID badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Text(
              '#${analysisResult.id.substring(0, 6).toUpperCase()}',
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 11,
                fontWeight: FontWeight.w600,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroImage(
      BuildContext context, double screenWidth, double screenHeight) {
    return GestureDetector(
      onTap: () => _showFullScreenImage(context),
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
            children: [
              ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: SizedBox(
                height: screenHeight * 0.28,
                  width: double.infinity,
                child: CachedNetworkImage(
                  imageUrl: analysisResult.scanImage!,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.white.withOpacity(0.05),
                    child: const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.cyan,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.white.withOpacity(0.05),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(CupertinoIcons.photo,
                            color: Colors.white.withOpacity(0.2), size: 48),
                        const SizedBox(height: 8),
                        Text(
                          'Image unavailable',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.3),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Top gradient
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Bottom gradient
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.center,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.5),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Zoom hint
            Positioned(
              bottom: 14,
              right: 14,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(10),
                      border:
                          Border.all(color: Colors.white.withOpacity(0.15)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.arrow_up_left_arrow_down_right,
                            color: Colors.white.withOpacity(0.8), size: 13),
                        const SizedBox(width: 5),
                        Text(
                          'View full',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Scan label on image
            Positioned(
              top: 14,
              left: 14,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(10),
                      border:
                          Border.all(color: Colors.white.withOpacity(0.15)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.radiowaves_left,
                            color: Colors.cyan.shade200, size: 13),
                        const SizedBox(width: 5),
                        Text(
                          'Medical Scan',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassificationCard(_DetailStyle style, double screenWidth) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            style.bgColor.withOpacity(0.3),
            Colors.white.withOpacity(0.05),
          ],
        ),
        border: Border.all(color: style.borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: style.color.withOpacity(0.08),
            blurRadius: 20,
            spreadRadius: -2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.045),
            child: Row(
              children: [
                // Animated icon
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: style.bgColor,
                    border: Border.all(color: style.borderColor),
                    boxShadow: [
                      BoxShadow(
                        color: style.color.withOpacity(0.15),
                        blurRadius: 12,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Icon(style.icon, color: style.color, size: 26),
                )
                    .animate(onPlay: (c) => c.repeat(reverse: true))
                    .scaleXY(
                        begin: 1.0,
                        end: 1.08,
                        duration: 1600.ms,
                        curve: Curves.easeInOut),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Classification Result',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        analysisResult.predicatedLable,
                        style: TextStyle(
                          color: style.color,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: style.bgColor.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(CupertinoIcons.shield_lefthalf_fill,
                                color: style.color, size: 12),
                            const SizedBox(width: 5),
                            Text(
                              style.severity,
                              style: TextStyle(
                                color: style.color,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnalysisSection(double screenWidth, double screenHeight) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.045),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.cyan.withOpacity(0.2),
                            Colors.blue.withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: Colors.cyan.withOpacity(0.25)),
                      ),
                      child: Icon(
                        Icons.psychology_rounded,
                        color: Colors.cyan.shade200,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Detailed Analysis',
                            style:
                                AppTextStyles.title18WhiteBold.copyWith(fontSize: 16),
                          ),
                          Text(
                            'Gemini AI Interpretation',
                            style: TextStyle(
                              color: Colors.cyan.shade200.withOpacity(0.5),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.auto_awesome_rounded,
                      color: Colors.cyan.shade200.withOpacity(0.4),
                      size: 18,
                    )
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .scaleXY(
                            begin: 0.9,
                            end: 1.1,
                            duration: 1200.ms,
                            curve: Curves.easeInOut),
                  ],
                ),
                SizedBox(height: screenHeight * 0.015),
                // Analysis text
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.04),
                    borderRadius: BorderRadius.circular(14),
                    border:
                        Border.all(color: Colors.white.withOpacity(0.06)),
                  ),
                  child: SelectableText(
                    analysisResult.predicatedDescription ??
                        'No description available.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: 14,
                      height: 1.7,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsGrid(
      _DetailStyle style, double screenWidth, double screenHeight) {
    return Row(
      children: [
        // Patient ID card
        Expanded(
          child: _buildDetailTile(
            icon: CupertinoIcons.person_crop_circle_fill,
            iconColor: Colors.blue.shade300,
            label: 'Patient ID',
            value: analysisResult.patientId != null &&
                    analysisResult.patientId!.length >= 8
                ? '#${analysisResult.patientId!.substring(0, 8).toUpperCase()}'
                : 'N/A',
            screenWidth: screenWidth,
          ),
        ),
        const SizedBox(width: 12),
        // Date card
        Expanded(
          child: _buildDetailTile(
            icon: CupertinoIcons.calendar,
            iconColor: Colors.purple.shade300,
            label: 'Created',
                value: analysisResult.createdAt != null
                ? DateFormat('MMM dd, yyyy').format(analysisResult.createdAt!)
                : 'N/A',
            screenWidth: screenWidth,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailTile({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required double screenWidth,
  }) {
    return Container(
      clipBehavior: Clip.hardEdge,
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: iconColor.withOpacity(0.2)),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.45),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendation(double screenWidth) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.amber.withOpacity(0.1),
            Colors.orange.withOpacity(0.04),
          ],
        ),
        border: Border.all(color: Colors.amber.withOpacity(0.18)),
      ),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.amber.withOpacity(0.2)),
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                color: Colors.amber.shade300,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Important Notice',
                    style: TextStyle(
                      color: Colors.amber.shade200,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'This AI analysis is for screening purposes only. Please consult with a medical specialist for confirmation, further testing, and treatment planning.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.55),
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFullScreenImage(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.9),
      builder: (ctx) => GestureDetector(
        onTap: () => Navigator.pop(ctx),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              Center(
                child: InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: CachedNetworkImage(
                    imageUrl: analysisResult.scanImage!,
                    fit: BoxFit.contain,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(
                        color: Colors.cyan,
                        strokeWidth: 2,
                      ),
                    ),
                    errorWidget: (context, url, error) => Icon(
                      CupertinoIcons.photo,
                      color: Colors.white.withOpacity(0.3),
                      size: 64,
                    ),
                  ),
                ),
              ),
              // Close button
              Positioned(
                top: MediaQuery.of(ctx).padding.top + 12,
                right: 16,
                child: GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.15)),
                        ),
                        child: const Icon(
                          CupertinoIcons.xmark,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Pinch to zoom hint
              Positioned(
                bottom: MediaQuery.of(ctx).padding.bottom + 24,
                left: 0,
                right: 0,
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.1)),
                        ),
                        child: Text(
                          'Pinch to zoom • Tap to close',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailStyle {
  final Color color;
  final Color bgColor;
  final Color borderColor;
  final IconData icon;
  final String severity;

  _DetailStyle({
    required this.color,
    required this.bgColor,
    required this.borderColor,
    required this.icon,
    required this.severity,
  });
}
