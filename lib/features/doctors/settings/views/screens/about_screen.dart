import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/frosted_glass_container.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBody(
        child: SafeArea(
          child: Column(
            children: [
              // App bar
              _buildAppBar(context, screenWidth, isSmallScreen),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02,
                  ),
                  child: Column(
                    children: [
                      // Logo & version
                      _buildLogoSection(screenHeight, isSmallScreen),

                      SizedBox(height: screenHeight * 0.03),

                      // About description
                      FrostedGlassContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSectionHeader(
                              Icons.info_outline_rounded,
                              "About Care Path",
                              isSmallScreen,
                            ),
                            SizedBox(height: screenHeight * 0.015),
                            Text(
                              "Care Path is an AI-powered medical imaging analysis application designed to assist healthcare professionals in the early detection and diagnosis of Ovarian and Breast Cancer.",
                              style: AppTextStyles.title14White70.copyWith(
                                height: 1.6,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.012),
                            Text(
                              "Using advanced deep learning algorithms, Care Path analyzes medical scans and provides rapid, accurate predictions to support clinical decision-making.",
                              style: AppTextStyles.title14White70.copyWith(
                                height: 1.6,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 200.ms)
                          .moveY(begin: 30, end: 0),

                      SizedBox(height: screenHeight * 0.02),

                      // Features
                      FrostedGlassContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSectionHeader(
                              Icons.star_outline_rounded,
                              "Key Features",
                              isSmallScreen,
                            ),
                            SizedBox(height: screenHeight * 0.015),
                            _buildFeatureItem(
                              Icons.medical_services_rounded,
                              "Ovarian Cancer Detection",
                              "AI-powered analysis of ovarian ultrasound scans",
                              Colors.blue.shade300,
                            ),
                            SizedBox(height: screenHeight * 0.012),
                            _buildFeatureItem(
                              Icons.favorite_rounded,
                              "Breast Cancer Detection",
                              "Advanced analysis of breast imaging scans",
                              Colors.pinkAccent.shade100,
                            ),
                            SizedBox(height: screenHeight * 0.012),
                            _buildFeatureItem(
                              Icons.people_rounded,
                              "Patient Management",
                              "Organize and track patient records efficiently",
                              Colors.green.shade300,
                            ),
                            SizedBox(height: screenHeight * 0.012),
                            _buildFeatureItem(
                              Icons.history_rounded,
                              "Scan History",
                              "Complete history of all analyses and results",
                              Colors.amber.shade300,
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 400.ms)
                          .moveY(begin: 30, end: 0),

                      SizedBox(height: screenHeight * 0.02),

                      // Team / Credits
                      FrostedGlassContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSectionHeader(
                              Icons.code_rounded,
                              "Development",
                              isSmallScreen,
                            ),
                            SizedBox(height: screenHeight * 0.015),
                            _buildInfoTile(
                              "Version",
                              "1.0.0",
                              Icons.new_releases_outlined,
                            ),
                            SizedBox(height: screenHeight * 0.01),
                            _buildInfoTile(
                              "Platform",
                              "Flutter & Supabase",
                              Icons.devices_rounded,
                            ),
                            SizedBox(height: screenHeight * 0.01),
                            _buildInfoTile(
                              "AI Engine",
                              "Deep Learning (CNN)",
                              Icons.psychology_rounded,
                            ),
                            SizedBox(height: screenHeight * 0.01),
                            _buildInfoTile(
                              "Project",
                              "Graduation Project 2025",
                              Icons.school_rounded,
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 600.ms)
                          .moveY(begin: 30, end: 0),

                      SizedBox(height: screenHeight * 0.02),

                      // Disclaimer
                      FrostedGlassContainer(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.warning_amber_rounded,
                              color: Colors.amber.shade200,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                "Disclaimer: This application is intended as a diagnostic support tool and should not replace professional medical judgment. Always consult qualified healthcare professionals for clinical decisions.",
                                style: AppTextStyles.title12White70.copyWith(
                                  height: 1.5,
                                  color: Colors.white.withOpacity(0.6),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 800.ms)
                          .moveY(begin: 20, end: 0),

                      SizedBox(height: screenHeight * 0.02),

                      // Copyright
                      Text(
                        "© 2025 Care Path. All rights reserved.",
                        style: AppTextStyles.title12White70.copyWith(
                          color: Colors.white.withOpacity(0.4),
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(duration: 500.ms, delay: 900.ms),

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

  Widget _buildAppBar(
      BuildContext context, double screenWidth, bool isSmallScreen) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: 8,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.popScreen(),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: isSmallScreen ? 18 : 20,
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.03),
          Text("About", style: AppTextStyles.title24WhiteBold),
          const Spacer(),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 500.ms)
        .moveY(begin: -20, end: 0);
  }

  Widget _buildLogoSection(double screenHeight, bool isSmallScreen) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(isSmallScreen ? 24 : 32),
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
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.1),
                blurRadius: 25,
                spreadRadius: 3,
              ),
            ],
          ),
          child: Image.asset(
            AppImages.logoWithoutBackgroundImage,
            height:
                isSmallScreen ? screenHeight * 0.06 : screenHeight * 0.08,
            fit: BoxFit.contain,
          ),
        )
            .animate()
            .fadeIn(duration: 800.ms)
            .scale(
              begin: const Offset(0.5, 0.5),
              end: const Offset(1, 1),
              duration: 900.ms,
              curve: Curves.elasticOut,
            ),
        SizedBox(height: screenHeight * 0.015),
        Text(
          "Care Path",
          style: AppTextStyles.title28WhiteW500.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 200.ms),
        SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Text(
            "v1.0.0",
            style: AppTextStyles.title14White70.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: 300.ms)
            .scale(
              begin: const Offset(0.8, 0.8),
              end: const Offset(1, 1),
            ),
      ],
    );
  }

  Widget _buildSectionHeader(
      IconData icon, String title, bool isSmallScreen) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(isSmallScreen ? 6 : 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Icon(
            icon,
            color: Colors.white.withOpacity(0.9),
            size: isSmallScreen ? 16 : 18,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: isSmallScreen ? 14 : 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.title14White.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2),
              Text(
                subtitle,
                style: AppTextStyles.title12White70.copyWith(
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.white54, size: 18),
        const SizedBox(width: 10),
        Text(label, style: AppTextStyles.title14White70),
        const Spacer(),
        Text(
          value,
          style: AppTextStyles.title14White.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}





