import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/localization/app_translations.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/view_models/cubit/home_stats_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/image_carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BreastTab extends StatelessWidget {
  const BreastTab({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.04,
          vertical: screenHeight * 0.015,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header card
            FrostedGlassContainer(
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(isSmallScreen ? 10 : 14),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Colors.pinkAccent.withOpacity(0.3),
                          Colors.pink.withOpacity(0.15),
                        ],
                      ),
                      border: Border.all(
                        color: Colors.pinkAccent.withOpacity(0.4),
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      Icons.favorite_rounded,
                      color: Colors.pinkAccent.shade100,
                      size: isSmallScreen ? 24 : 28,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.tr('breast_cancer'),
                          style: AppTextStyles.title20WhiteBold,
                        ),
                        SizedBox(height: 4),
                        Text(
                          context.tr('ai_detection_analysis'),
                          style: AppTextStyles.title14White70,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 600.ms, curve: Curves.easeOut)
                .moveY(begin: -20, end: 0, duration: 600.ms),

            SizedBox(height: screenHeight * 0.02),

            // Stats row
            BlocBuilder<HomeStatsCubit, HomeStatsState>(
              builder: (context, state) {
                final cubit = context.read<HomeStatsCubit>();
                final isLoading = state is HomeStatsLoading;
                return Row(
                  children: [
                    Expanded(
                      child: _BreastStatCard(
                        icon: Icons.analytics_rounded,
                        title: context.tr('total_scans'),
                        value: isLoading ? "..." : "${cubit.breastTotal}",
                        color: Colors.pinkAccent.shade100,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Expanded(
                      child: _BreastStatCard(
                        icon: Icons.trending_up_rounded,
                        title: context.tr('this_week'),
                        value: isLoading ? "..." : "${cubit.breastThisWeek}",
                        color: Colors.green.shade300,
                      ),
                    ),
                  ],
                );
              },
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 200.ms)
                .moveY(begin: 20, end: 0),

            SizedBox(height: screenHeight * 0.02),

            // Image Carousel Slider
            ImageCarouselSlider(
              accentColor: Colors.pinkAccent.shade100,
              items: [
                CarouselItem(
                  imageUrl:
                      'https://images.unsplash.com/photo-1631815588090-d4bfec5b1ccb?w=800&q=80',
                  title: context.tr('carousel_breast_1_title'),
                  subtitle: context.tr('carousel_breast_1_subtitle'),
                ),
                CarouselItem(
                  imageUrl:
                      'https://images.unsplash.com/photo-1618498082410-b4aa22193b38?w=800&q=80',
                  title: context.tr('carousel_breast_2_title'),
                  subtitle: context.tr('carousel_breast_2_subtitle'),
                ),
                CarouselItem(
                  imageUrl:
                      'https://images.unsplash.com/photo-1581595220892-b0739db3ba8c?w=800&q=80',
                  title: context.tr('carousel_breast_3_title'),
                  subtitle: context.tr('carousel_breast_3_subtitle'),
                ),
                CarouselItem(
                  imageUrl:
                      'https://images.unsplash.com/photo-1584982751601-97dcc096659c?w=800&q=80',
                  title: context.tr('carousel_breast_4_title'),
                  subtitle: context.tr('carousel_breast_4_subtitle'),
                ),
              ],
            ),

            SizedBox(height: screenHeight * 0.02),

            // Section title
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.pinkAccent.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.tr('quick_actions'),
                    style: AppTextStyles.title18WhiteBold,
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 300.ms)
                .moveX(begin: -15, end: 0),

            SizedBox(height: screenHeight * 0.01),

            // Services grid
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: screenWidth * 0.03,
              mainAxisSpacing: screenHeight * 0.015,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _BreastServiceCard(
                  icon: Icons.document_scanner_rounded,
                  title: context.tr('new_scan'),
                  subtitle: context.tr('breast_analysis'),
                  accentColor: Colors.pinkAccent.shade100,
                  onTap: () => context.pushScreen(RouteNames.scanScreen, arguments: 'breast'),
                  delay: 400,
                ),
                _BreastServiceCard(
                  icon: Icons.history_rounded,
                  title: context.tr('history'),
                  subtitle: context.tr('past_results'),
                  accentColor: Colors.amber.shade300,
                  onTap: () =>
                      context.pushScreen(RouteNames.analysisHistoryScreen),
                  delay: 500,
                ),
                _BreastServiceCard(
                  icon: Icons.assessment_rounded,
                  title: context.tr('results'),
                  subtitle: context.tr('view_reports'),
                  accentColor: Colors.green.shade300,
                  onTap: () =>
                      context.pushScreen(RouteNames.reportsScreen, arguments: 'breast'),
                  delay: 600,
                ),
                _BreastServiceCard(
                  icon: Icons.people_rounded,
                  title: context.tr('patients'),
                  subtitle: context.tr('manage_info'),
                  accentColor: Colors.purple.shade200,
                  onTap: () => context.pushScreen(RouteNames.patientsScreen, arguments: 'breast'),
                  delay: 700,
                ),
              ],
            ),

            SizedBox(height: screenHeight * 0.008),

            // Info card
            FrostedGlassContainer(
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.amber.withOpacity(0.3),
                      ),
                    ),
                    child: Icon(
                      Icons.info_outline_rounded,
                      color: Colors.amber.shade200,
                      size: 22,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  Expanded(
                    child: Text(
                      "Upload mammogram or ultrasound images for AI-powered breast cancer screening.",
                      style: AppTextStyles.title14White70.copyWith(
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms, delay: 750.ms)
                .moveY(begin: 15, end: 0),

            // Extra bottom padding so content scrolls above the bottom nav bar
            SizedBox(height: screenHeight * 0.12),
          ],
        ),
      ),
    );
  }
}

class _BreastStatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _BreastStatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return FrostedGlassContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 6),
              Text(title, style: AppTextStyles.title14White70),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.008),
          Text(value, style: AppTextStyles.title28WhiteW500),
        ],
      ),
    );
  }
}

class _BreastServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;
  final int delay;

  const _BreastServiceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return GestureDetector(
      onTap: onTap,
      child: FrostedGlassContainer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    accentColor.withOpacity(0.35),
                    accentColor.withOpacity(0.12),
                  ],
                ),
                border: Border.all(
                  color: accentColor.withOpacity(0.45),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: accentColor.withOpacity(0.25),
                    blurRadius: 16,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Icon(
                icon,
                color: accentColor,
                size: isSmallScreen ? 26 : 30,
              ),
            ),
            SizedBox(height: screenHeight * 0.012),
            Text(
              title,
              style: AppTextStyles.title18WhiteBold,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2),
            Text(
              subtitle,
              style: AppTextStyles.title12White70,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms, delay: Duration(milliseconds: delay))
        .scale(
          begin: const Offset(0.85, 0.85),
          end: const Offset(1, 1),
          duration: 500.ms,
          delay: Duration(milliseconds: delay),
          curve: Curves.easeOut,
        );
  }
}

