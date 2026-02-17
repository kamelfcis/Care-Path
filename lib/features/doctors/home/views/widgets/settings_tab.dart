import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/localization/app_translations.dart';
import 'package:detect_ovarian_cancer/core/localization/locale_cubit.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenHeight = mq.size.height;
    final screenWidth = mq.size.width;
    final bottomPadding = mq.padding.bottom;
    final topPadding = mq.padding.top;
    // Usable height minus system UI
    final usableHeight = screenHeight - topPadding - bottomPadding;

    // Responsive breakpoints
    final isSmallScreen = usableHeight < 600;
    final isMediumScreen = usableHeight >= 600 && usableHeight < 750;
    // Samsung A56 ~851dp height, usable ~790dp → large

    // Responsive scale factors
    final vSpacing = usableHeight * 0.012; // vertical gap unit
    final hPad = screenWidth * 0.045;

    final cacheHelper = getIt<CacheHelper>();
    final doctor = cacheHelper.getDoctorModel();

    // Profile avatar size
    final avatarPadding = isSmallScreen ? 12.0 : (isMediumScreen ? 14.0 : 16.0);
    final avatarImageHeight = isSmallScreen
        ? screenHeight * 0.03
        : (isMediumScreen ? screenHeight * 0.038 : screenHeight * 0.042);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: hPad,
          vertical: vSpacing,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile card
            FrostedGlassContainer(
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(avatarPadding),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.25),
                          Colors.white.withOpacity(0.1),
                        ],
                      ),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Image.asset(
                      AppImages.logoWithoutBackgroundImage,
                      height: avatarImageHeight,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.035),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctor?.name ?? context.tr('doctor'),
                          style: AppTextStyles.title20WhiteBold.copyWith(
                            fontSize: isSmallScreen ? 16 : 18,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          doctor?.email ?? "email@example.com",
                          style: AppTextStyles.title14White70.copyWith(
                            fontSize: isSmallScreen ? 12 : 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (doctor?.hospital != null &&
                            doctor!.hospital.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(
                                Icons.local_hospital_rounded,
                                color: Colors.white54,
                                size: isSmallScreen ? 12 : 14,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  doctor.hospital,
                                  style: AppTextStyles.title12White70.copyWith(
                                    fontSize: isSmallScreen ? 11 : 12,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 600.ms, curve: Curves.easeOut)
                .moveY(begin: -20, end: 0, duration: 600.ms),

            SizedBox(height: vSpacing * 2),

            // Section title - Account
            _SectionTitle(title: context.tr('account'), delay: 200)
                .animate()
                .fadeIn(duration: 500.ms, delay: 200.ms)
                .moveX(begin: -15, end: 0),

            SizedBox(height: vSpacing * 0.8),

            FrostedGlassContainer(
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.person_outline_rounded,
                    title: context.tr('profile'),
                    subtitle: context.tr('view_edit_profile'),
                    onTap: () => context.pushScreen(RouteNames.profileScreen),
                  ),
                  _buildDivider(),
                  _SettingsTile(
                    icon: Icons.lock_outline_rounded,
                    title: context.tr('change_password'),
                    subtitle: context.tr('update_your_password'),
                    onTap: () =>
                        context.pushScreen(RouteNames.changePasswordScreen),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 300.ms)
                .moveY(begin: 20, end: 0),

            SizedBox(height: vSpacing * 1.5),

            // Section title - App
            _SectionTitle(title: context.tr('application'), delay: 400)
                .animate()
                .fadeIn(duration: 500.ms, delay: 400.ms)
                .moveX(begin: -15, end: 0),

            SizedBox(height: vSpacing * 0.8),

            FrostedGlassContainer(
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.language_rounded,
                    title: context.tr('language'),
                    subtitle: cacheHelper.language == 'en'
                        ? context.tr('english')
                        : context.tr('arabic'),
                    trailing: _buildLanguageToggle(context),
                    onTap: () {},
                  ),
                  _buildDivider(),
                  _SettingsTile(
                    icon: Icons.workspace_premium_rounded,
                    title: context.tr('subscription'),
                    subtitle: context.tr('manage_your_plan'),
                    onTap: () => context.pushScreen(RouteNames.subscriptionScreen),
                  ),
                  _buildDivider(),
                  _SettingsTile(
                    icon: Icons.info_outline_rounded,
                    title: context.tr('about'),
                    subtitle: context.tr('care_path_version'),
                    onTap: () => context.pushScreen(RouteNames.aboutScreen),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 500.ms)
                .moveY(begin: 20, end: 0),

            SizedBox(height: vSpacing * 2),

            // Logout button
            GestureDetector(
              onTap: () => _showLogoutDialog(context),
              child: FrostedGlassContainer(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.logout_rounded,
                      color: Colors.redAccent.shade100,
                      size: isSmallScreen ? 20 : 22,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      context.tr('sign_out'),
                      style: AppTextStyles.title18WhiteBold.copyWith(
                        color: Colors.redAccent.shade100,
                        fontSize: isSmallScreen ? 15 : 17,
                      ),
                    ),
                  ],
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 650.ms)
                .moveY(begin: 20, end: 0)
                .shimmer(
                  delay: 1200.ms,
                  duration: 1500.ms,
                  color: Colors.red.withOpacity(0.1),
                ),

            // Bottom padding — account for nav bar + safe area
            SizedBox(height: bottomPadding + screenHeight * 0.1),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageToggle(BuildContext context) {
    final isArabic = getIt<CacheHelper>().language == 'ar';
    return GestureDetector(
      onTap: () => _showLanguageConfirmDialog(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withOpacity(0.25),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isArabic ? "🇪🇬" : "🇺🇸",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(width: 6),
            Text(
              isArabic ? "AR" : "EN",
              style: AppTextStyles.title14White.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.swap_horiz_rounded,
              color: Colors.white.withOpacity(0.7),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageConfirmDialog(BuildContext context) {
    final isArabic = getIt<CacheHelper>().language == 'ar';
    final targetLang = isArabic ? 'en' : 'ar';
    final targetFlag = isArabic ? '🇺🇸' : '🇪🇬';
    final targetLabel = isArabic
        ? context.tr('switch_to_english')
        : context.tr('switch_to_arabic');
    final targetSubtitle = isArabic
        ? context.tr('switch_to_english_subtitle')
        : context.tr('switch_to_arabic_subtitle');

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Language',
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (_, __, ___) => const SizedBox.shrink(),
      transitionBuilder: (ctx, animation, secondaryAnimation, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutBack,
        );
        return ScaleTransition(
          scale: curvedAnimation,
          child: FadeTransition(
            opacity: animation,
            child: Center(
              child: _LanguageConfirmContent(
                targetLang: targetLang,
                targetFlag: targetFlag,
                targetLabel: targetLabel,
                targetSubtitle: targetSubtitle,
                isCurrentlyArabic: isArabic,
                parentContext: context,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.white.withOpacity(0.15),
      height: 1,
      thickness: 1,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmall = screenHeight < 700;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1B3992).withOpacity(0.95),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: Colors.white.withOpacity(0.2),
          ),
        ),
        insetPadding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.08,
          vertical: 24,
        ),
        contentPadding: EdgeInsets.fromLTRB(
          24,
          isSmall ? 12 : 16,
          24,
          isSmall ? 8 : 12,
        ),
        title: Text(
          context.tr('sign_out'),
          style: AppTextStyles.title20WhiteBold.copyWith(
            fontSize: isSmall ? 18 : 20,
          ),
        ),
        content: Text(
          context.tr('sign_out_confirm'),
          style: AppTextStyles.title16White70.copyWith(
            fontSize: isSmall ? 14 : 15,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              context.tr('cancel'),
              style: AppTextStyles.title16White500.copyWith(
                fontSize: isSmall ? 14 : 16,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await getIt<SupabaseClient>().auth.signOut();
              await getIt<CacheHelper>().clearLoginData();
              if (context.mounted) {
                context.pushAndRemoveUntilScreen(RouteNames.signOrGuestScreen);
              }
            },
            child: Text(
              context.tr('sign_out'),
              style: AppTextStyles.title16White500.copyWith(
                color: Colors.redAccent.shade100,
                fontWeight: FontWeight.bold,
                fontSize: isSmall ? 14 : 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final int delay;

  const _SectionTitle({required this.title, required this.delay});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmall = screenHeight < 700;
    final barHeight = isSmall ? 16.0 : 20.0;

    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Row(
        children: [
          Container(
            width: 4,
            height: barHeight,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              title,
              style: AppTextStyles.title18WhiteBold.copyWith(
                fontSize: isSmall ? 15 : 17,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    final isMediumScreen = screenHeight >= 700 && screenHeight < 800;

    final tileVerticalPad =
        isSmallScreen ? 8.0 : (isMediumScreen ? 11.0 : 13.0);
    final iconBoxPad = isSmallScreen ? 7.0 : 8.0;
    final iconSize = isSmallScreen ? 18.0 : (isMediumScreen ? 20.0 : 22.0);
    final titleFontSize =
        isSmallScreen ? 14.0 : (isMediumScreen ? 15.0 : 16.0);
    final subtitleFontSize =
        isSmallScreen ? 11.0 : (isMediumScreen ? 11.5 : 12.0);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: tileVerticalPad),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(iconBoxPad),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: Colors.white.withOpacity(0.8),
                size: iconSize,
              ),
            ),
            SizedBox(width: screenWidth * 0.035),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.title16WhiteBold.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: titleFontSize,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTextStyles.title12White70.copyWith(
                      fontSize: subtitleFontSize,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            trailing ??
                Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.white.withOpacity(0.5),
                  size: isSmallScreen ? 20 : 22,
                ),
          ],
        ),
      ),
    );
  }
}

class _LanguageConfirmContent extends StatelessWidget {
  final String targetLang;
  final String targetFlag;
  final String targetLabel;
  final String targetSubtitle;
  final bool isCurrentlyArabic;
  final BuildContext parentContext;

  const _LanguageConfirmContent({
    required this.targetLang,
    required this.targetFlag,
    required this.targetLabel,
    required this.targetSubtitle,
    required this.isCurrentlyArabic,
    required this.parentContext,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenWidth = mq.size.width;
    final screenHeight = mq.size.height;
    final isSmall = screenHeight < 700;
    final isMedium = screenHeight >= 700 && screenHeight < 800;

    // Responsive dialog width — narrower on small screens
    final dialogWidth = screenWidth * (isSmall ? 0.88 : 0.82);
    // Responsive paddings
    final contentPadH = isSmall ? 18.0 : (isMedium ? 20.0 : 24.0);
    final contentPadTop = isSmall ? 20.0 : (isMedium ? 24.0 : 28.0);
    final contentPadBot = isSmall ? 18.0 : (isMedium ? 20.0 : 24.0);
    final globeIconSize = isSmall ? 26.0 : (isMedium ? 28.0 : 32.0);
    final globePad = isSmall ? 14.0 : (isMedium ? 16.0 : 18.0);
    final flagFontSize = isSmall ? 24.0 : (isMedium ? 27.0 : 30.0);
    final arrowSize = isSmall ? 22.0 : (isMedium ? 25.0 : 28.0);
    final arrowPadH = isSmall ? 10.0 : (isMedium ? 13.0 : 16.0);
    final langSwitchPadH = isSmall ? 14.0 : (isMedium ? 17.0 : 20.0);
    final langSwitchPadV = isSmall ? 12.0 : (isMedium ? 14.0 : 16.0);
    final buttonPadV = isSmall ? 11.0 : (isMedium ? 12.0 : 14.0);
    final titleFontSize = isSmall ? 18.0 : (isMedium ? 20.0 : 22.0);
    final subtitleFontSize = isSmall ? 12.5 : (isMedium ? 13.0 : 14.0);
    final langNameFontSize = isSmall ? 12.0 : 13.0;
    final buttonFontSize = isSmall ? 13.0 : 15.0;
    final checkIconSize = isSmall ? 16.0 : 18.0;
    final vGap1 = isSmall ? 14.0 : (isMedium ? 16.0 : 20.0);
    final vGap2 = isSmall ? 6.0 : 8.0;
    final vGap3 = isSmall ? 16.0 : (isMedium ? 20.0 : 24.0);
    final vGap4 = isSmall ? 20.0 : (isMedium ? 24.0 : 28.0);

    return Material(
      color: Colors.transparent,
      child: Container(
        width: dialogWidth,
        margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: Colors.white.withOpacity(0.15),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0D2B6B).withOpacity(0.6),
              blurRadius: 40,
              spreadRadius: 5,
            ),
            BoxShadow(
              color: Colors.cyan.withOpacity(0.08),
              blurRadius: 60,
              spreadRadius: -5,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF102A6A).withOpacity(0.92),
                    const Color(0xFF0D2259).withOpacity(0.95),
                    const Color(0xFF081842).withOpacity(0.98),
                  ],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Top accent line
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.cyan.shade300,
                          Colors.blue.shade400,
                          Colors.purple.shade300,
                        ],
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28),
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      contentPadH,
                      contentPadTop,
                      contentPadH,
                      contentPadBot,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Globe icon with glow
                        Container(
                          padding: EdgeInsets.all(globePad),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.cyan.withOpacity(0.25),
                                Colors.blue.withOpacity(0.1),
                              ],
                            ),
                            border: Border.all(
                              color: Colors.cyan.withOpacity(0.35),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.cyan.withOpacity(0.2),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.translate_rounded,
                            color: Colors.cyan.shade200,
                            size: globeIconSize,
                          ),
                        )
                            .animate(
                                onPlay: (c) => c.repeat(reverse: true))
                            .scaleXY(
                              begin: 1.0,
                              end: 1.06,
                              duration: 1800.ms,
                              curve: Curves.easeInOut,
                            ),

                        SizedBox(height: vGap1),

                        // Title
                        Text(
                          parentContext.tr('change_language'),
                          style: AppTextStyles.title20WhiteBold.copyWith(
                            fontSize: titleFontSize,
                            letterSpacing: 0.3,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: vGap2),

                        // Subtitle
                        Text(
                          parentContext.tr('change_language_confirm'),
                          style: AppTextStyles.title14White70.copyWith(
                            height: 1.5,
                            fontSize: subtitleFontSize,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: vGap3),

                        // Language switch visual
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: langSwitchPadH,
                            vertical: langSwitchPadV,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Current language
                              Flexible(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      isCurrentlyArabic ? "🇪🇬" : "🇺🇸",
                                      style: TextStyle(fontSize: flagFontSize),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      isCurrentlyArabic
                                          ? "العربية"
                                          : "English",
                                      style: AppTextStyles.title14White70
                                          .copyWith(fontSize: langNameFontSize),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),

                              // Arrow animation
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: arrowPadH),
                                child: Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Colors.cyan.shade200,
                                  size: arrowSize,
                                )
                                    .animate(
                                        onPlay: (c) =>
                                            c.repeat(reverse: true))
                                    .moveX(
                                      begin: -4,
                                      end: 4,
                                      duration: 800.ms,
                                      curve: Curves.easeInOut,
                                    ),
                              ),

                              // Target language
                              Flexible(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      targetFlag,
                                      style: TextStyle(fontSize: flagFontSize),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      isCurrentlyArabic
                                          ? "English"
                                          : "العربية",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: langNameFontSize,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: 200.ms)
                            .scaleXY(begin: 0.95, end: 1.0),

                        SizedBox(height: vGap4),

                        // Buttons
                        Row(
                          children: [
                            // Cancel button
                            Expanded(
                              child: GestureDetector(
                                onTap: () => Navigator.of(context).pop(),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: buttonPadV),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.15),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      parentContext.tr('cancel'),
                                      style: AppTextStyles.title16White500
                                          .copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontSize: buttonFontSize,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            // Confirm button
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.of(context).pop();
                                  parentContext
                                      .read<LocaleCubit>()
                                      .toggleLanguage();
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: buttonPadV),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.cyan.shade400,
                                        Colors.blue.shade600,
                                      ],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.cyan.withOpacity(0.3),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.check_rounded,
                                          color: Colors.white,
                                          size: checkIconSize,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          parentContext.tr('change'),
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: buttonFontSize,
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
                                    delay: 600.ms,
                                    duration: 1500.ms,
                                    color: Colors.white.withOpacity(0.15),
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
        ),
      ),
    );
  }
}
