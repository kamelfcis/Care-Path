import 'dart:ui';

import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/localization/app_translations.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Shows a dialog that tells the user they've reached their daily limit
/// and encourages them to upgrade their plan.
Future<void> showUpgradeDialog({
  required BuildContext context,
  required String featureName, // 'Scan' or 'Chat'
  required int dailyLimit,
  required String currentPlan,
}) async {
  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Upgrade',
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, anim1, anim2) {
      return const SizedBox.shrink();
    },
    transitionBuilder: (context, anim1, anim2, child) {
      final curvedValue = Curves.easeOutBack.transform(anim1.value);
      return Transform.scale(
        scale: curvedValue,
        child: Opacity(
          opacity: anim1.value,
          child: _UpgradeDialogContent(
            featureName: featureName,
            dailyLimit: dailyLimit,
            currentPlan: currentPlan,
          ),
        ),
      );
    },
  );
}

class _UpgradeDialogContent extends StatelessWidget {
  const _UpgradeDialogContent({
    required this.featureName,
    required this.dailyLimit,
    required this.currentPlan,
  });

  final String featureName;
  final int dailyLimit;
  final String currentPlan;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            width: screenWidth * 0.85,
            padding: EdgeInsets.all(isSmallScreen ? 22 : 28),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.kPrimaryColor.withOpacity(0.9),
                  AppColors.kFourthColor.withOpacity(0.9),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon
                  Container(
                    padding: EdgeInsets.all(isSmallScreen ? 14 : 18),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.amber.withOpacity(0.15),
                      border: Border.all(
                        color: Colors.amber.withOpacity(0.4),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.lock_rounded,
                      color: Colors.amber,
                      size: isSmallScreen ? 32 : 38,
                    ),
                  )
                      .animate()
                      .scale(
                          begin: const Offset(0.5, 0.5),
                          end: const Offset(1, 1),
                          duration: 500.ms,
                          curve: Curves.elasticOut)
                      .shimmer(
                          delay: 800.ms,
                          duration: 1200.ms,
                          color: Colors.amber.withOpacity(0.3)),
                  SizedBox(height: isSmallScreen ? 14 : 18),
                  // Title
                  Text(
                    context.tr('daily_limit_reached'),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isSmallScreen ? 20 : 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isSmallScreen ? 8 : 10),
                  // Description
                  Text(
                    '${context.tr('daily_limit_desc_1')} $dailyLimit $featureName${dailyLimit > 1 ? 's' : ''} '
                    '${context.tr('daily_limit_desc_2')} ${currentPlan.toUpperCase()} ${context.tr('daily_limit_desc_3')}\n\n'
                    '${context.tr('upgrade_to_get_more')}',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: isSmallScreen ? 13 : 14,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isSmallScreen ? 20 : 24),
                  // Upgrade Button
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.kPrimaryButtonColor,
                            AppColors.kFourthButtonColor,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color:
                                AppColors.kPrimaryButtonColor.withOpacity(0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(context).pop();
                          context.pushScreen(RouteNames.subscriptionScreen);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.symmetric(
                            vertical: isSmallScreen
                                ? screenHeight * 0.016
                                : screenHeight * 0.018,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(
                          Icons.workspace_premium_rounded,
                          color: Colors.amber,
                        ),
                        label: Text(
                          context.tr('upgrade_plan'),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isSmallScreen ? 15 : 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 10 : 12),
                  // Dismiss Button
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      context.tr('maybe_later'),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: isSmallScreen ? 13 : 14,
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

