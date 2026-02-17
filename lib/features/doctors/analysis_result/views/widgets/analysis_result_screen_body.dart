import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/view_models/cubit/analysis_result_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnalysisResultScreenBody extends StatelessWidget {
  const AnalysisResultScreenBody({
    super.key,
    required this.analysisResultModel,
  });
  final AnalysisResultModel analysisResultModel;

  // Color-coded label styling
  _ResultStyle get _resultStyle {
    final label = analysisResultModel.predicatedLable.toLowerCase();
    if (label.contains('malignant') || label.contains('high risk') || label.contains('cancer')) {
      return _ResultStyle(
        color: Colors.red.shade300,
        bgColor: Colors.red.withOpacity(0.12),
        borderColor: Colors.red.withOpacity(0.25),
        icon: CupertinoIcons.exclamationmark_triangle_fill,
        severity: 'High Risk',
        glowColor: Colors.red.withOpacity(0.15),
      );
    } else if (label.contains('suspicious') || label.contains('uncertain') || label.contains('borderline')) {
      return _ResultStyle(
        color: Colors.orange.shade300,
        bgColor: Colors.orange.withOpacity(0.12),
        borderColor: Colors.orange.withOpacity(0.25),
        icon: CupertinoIcons.question_circle_fill,
        severity: 'Moderate Risk',
        glowColor: Colors.orange.withOpacity(0.15),
      );
    } else if (label.contains('benign') || label.contains('normal') || label.contains('healthy')) {
      return _ResultStyle(
        color: Colors.green.shade300,
        bgColor: Colors.green.withOpacity(0.12),
        borderColor: Colors.green.withOpacity(0.25),
        icon: CupertinoIcons.checkmark_seal_fill,
        severity: 'Low Risk',
        glowColor: Colors.green.withOpacity(0.15),
      );
    }
    return _ResultStyle(
      color: Colors.cyan.shade200,
      bgColor: Colors.cyan.withOpacity(0.12),
      borderColor: Colors.cyan.withOpacity(0.25),
      icon: CupertinoIcons.doc_text_search,
      severity: 'Under Review',
      glowColor: Colors.cyan.withOpacity(0.15),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenWidth = mq.size.width;
    final screenHeight = mq.size.height;
    final style = _resultStyle;
    final hasImage = analysisResultModel.scanImage != null &&
        analysisResultModel.scanImage!.isNotEmpty;

    return GradientBody(
      child: BlocListener<AnalysisResultCubit, AnalysisResultState>(
        listener: (context, state) {
          if (state is SaveAnalysisResultSuccess) {
            context.popScreen();
            CustomQuickAlert.success(
              animationType: CustomQuickAlertAnimationType.scale,
              title: "Success",
              message: "Analysis result saved successfully",
            );
          }
          if (state is SaveAnalysisResultFailure) {
            CustomQuickAlert.error(
              animationType: CustomQuickAlertAnimationType.scale,
              title: "Error",
              message: state.message,
            );
          }
        },
        child: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(context, screenWidth),
              // Scrollable content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: screenHeight * 0.015),

                      // Result status card with animation
                      _buildResultStatusCard(style, screenWidth, screenHeight)
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 100.ms)
                          .scaleXY(begin: 0.95, end: 1.0, duration: 500.ms, delay: 100.ms),

                      SizedBox(height: screenHeight * 0.018),

                      // Scan image section
                      if (hasImage)
                        _buildScanImageSection(screenWidth, screenHeight)
                            .animate()
                            .fadeIn(duration: 500.ms, delay: 250.ms)
                            .moveY(begin: 15, end: 0, duration: 500.ms, delay: 250.ms),
                      if (hasImage) SizedBox(height: screenHeight * 0.018),

                      // AI Analysis section
                      _buildAIAnalysisSection(screenWidth, screenHeight)
                          .animate()
                          .fadeIn(duration: 500.ms, delay: 400.ms)
                          .moveY(begin: 15, end: 0, duration: 500.ms, delay: 400.ms),

                      SizedBox(height: screenHeight * 0.018),

                      // Recommendation
                      _buildRecommendation(screenWidth)
                          .animate()
                          .fadeIn(duration: 500.ms, delay: 550.ms)
                          .moveY(begin: 15, end: 0, duration: 500.ms, delay: 550.ms),

                      SizedBox(height: screenHeight * 0.025),

                      // Action buttons
                      _buildActionButtons(context, screenWidth, screenHeight)
                          .animate()
                          .fadeIn(duration: 500.ms, delay: 700.ms)
                          .moveY(begin: 20, end: 0, duration: 500.ms, delay: 700.ms),

                      SizedBox(height: screenHeight * 0.03),
                    ],
                  ),
                ),
              ),
            ],
          ),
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
                  'Analysis Results',
                  style: AppTextStyles.title20WhiteBold.copyWith(fontSize: 20),
                ),
                const SizedBox(height: 2),
                Text(
                  'AI-powered scan analysis',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          // Status badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.green.withOpacity(0.25)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle_rounded,
                    color: Colors.green.shade300, size: 14),
                const SizedBox(width: 5),
                Text(
                  'Complete',
                  style: TextStyle(
                    color: Colors.green.shade300,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).moveY(begin: -10, end: 0);
  }

  Widget _buildResultStatusCard(
      _ResultStyle style, double screenWidth, double screenHeight) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            style.bgColor.withOpacity(0.3),
            Colors.white.withOpacity(0.06),
          ],
        ),
        border: Border.all(color: style.borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: style.glowColor,
            blurRadius: 30,
            spreadRadius: -5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.05),
            child: Column(
              children: [
                // Icon + label row
                Row(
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
                            color: style.glowColor,
                            blurRadius: 16,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Icon(style.icon, color: style.color, size: 28),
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
                            'Classification',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.5),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            analysisResultModel.predicatedLable,
                            style: TextStyle(
                              color: style.color,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.02),
                // Severity bar
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.04),
                    borderRadius: BorderRadius.circular(14),
                    border:
                        Border.all(color: Colors.white.withOpacity(0.06)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(CupertinoIcons.shield_lefthalf_fill,
                              color: style.color, size: 16),
                          const SizedBox(width: 8),
                          Text(
                            'Risk Assessment',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: style.bgColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          style.severity,
                          style: TextStyle(
                            color: style.color,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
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

  Widget _buildScanImageSection(double screenWidth, double screenHeight) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: SizedBox(
              height: screenHeight * 0.25,
              width: double.infinity,
              child: CachedNetworkImage(
                imageUrl: analysisResultModel.scanImage!,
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
                  child: Icon(
                    CupertinoIcons.photo,
                    color: Colors.white.withOpacity(0.2),
                    size: 48,
                  ),
                ),
              ),
            ),
          ),
          // Bottom bar
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(bottom: Radius.circular(22)),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F2050).withOpacity(0.85),
                  border: Border(
                    top: BorderSide(color: Colors.white.withOpacity(0.08)),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(CupertinoIcons.photo_fill,
                        color: Colors.white.withOpacity(0.5), size: 16),
                    const SizedBox(width: 8),
                    Text(
                      'Scan Image',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Tap to zoom',
                      style: TextStyle(
                        color: Colors.cyan.shade200.withOpacity(0.6),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(CupertinoIcons.arrow_up_left_arrow_down_right,
                        color: Colors.cyan.shade200.withOpacity(0.6), size: 12),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIAnalysisSection(double screenWidth, double screenHeight) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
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
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.045),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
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
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Analysis',
                            style: AppTextStyles.title18WhiteBold,
                          ),
                          Text(
                            'Powered by Gemini AI',
                            style: TextStyle(
                              color: Colors.cyan.shade200.withOpacity(0.6),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Sparkle icon
                    Icon(
                      Icons.auto_awesome_rounded,
                      color: Colors.cyan.shade200.withOpacity(0.5),
                      size: 20,
                    )
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .scaleXY(
                            begin: 0.9,
                            end: 1.1,
                            duration: 1200.ms,
                            curve: Curves.easeInOut),
                  ],
                ),
                SizedBox(height: screenHeight * 0.018),
                // Description container
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.04),
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: Colors.white.withOpacity(0.06)),
                  ),
                  child: SelectableText(
                    analysisResultModel.predicatedDescription ??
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
                    'This AI analysis is for screening purposes only. Please consult with a specialist for confirmation and treatment planning.',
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

  Widget _buildActionButtons(
      BuildContext context, double screenWidth, double screenHeight) {
    return Row(
      children: [
        // Back to Home
        Expanded(
          child: GestureDetector(
            onTap: () =>
                context.pushAndRemoveUntilScreen(RouteNames.homeScreen),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: screenHeight * 0.018),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.12)),
              ),
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(CupertinoIcons.home,
                        color: Colors.white.withOpacity(0.8), size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Home',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // New Analysis
        Expanded(
          flex: 2,
          child: GestureDetector(
            onTap: () =>
                context.pushReplacementScreen(RouteNames.scanScreen),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: screenHeight * 0.018),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    Colors.cyan.shade400,
                    Colors.blue.shade600,
                    Colors.blue.shade700,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyan.withOpacity(0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(CupertinoIcons.plus_circle_fill,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    const Text(
                      'New Analysis',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
              .animate()
              .shimmer(
                delay: 1200.ms,
                duration: 1500.ms,
                color: Colors.white.withOpacity(0.1),
              ),
        ),
      ],
    );
  }
}

class _ResultStyle {
  final Color color;
  final Color bgColor;
  final Color borderColor;
  final IconData icon;
  final String severity;
  final Color glowColor;

  _ResultStyle({
    required this.color,
    required this.bgColor,
    required this.borderColor,
    required this.icon,
    required this.severity,
    required this.glowColor,
  });
}
