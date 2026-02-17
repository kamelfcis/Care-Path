import 'dart:ui';

import 'package:detect_ovarian_cancer/core/localization/app_translations.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/images/app_images.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/view_models/cubit/home_stats_cubit.dart';
import 'package:detect_ovarian_cancer/features/chatbot/views/floating_chatbot_button.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/breast_tab.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/ovarian_tab.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/widgets/settings_tab.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    OvarianTab(),
    BreastTab(),
    SettingsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenHeight < 700;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return BlocProvider(
      create: (_) => HomeStatsCubit(),
      child: Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBody(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Top app bar
              _buildTopBar(screenWidth, screenHeight, isSmallScreen),

              // Page content
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.05),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOut,
                        )),
                        child: child,
                      ),
                    );
                  },
                  child: KeyedSubtree(
                    key: ValueKey<int>(_currentIndex),
                    child: _pages[_currentIndex],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      extendBody: true,
      floatingActionButton:
          _currentIndex != 2 ? const FloatingChatbotButton() : null,
      bottomNavigationBar: _buildBottomNavBar(
          screenWidth, screenHeight, isSmallScreen, bottomPadding),
    ),
    );
  }

  Widget _buildTopBar(
      double screenWidth, double screenHeight, bool isSmallScreen) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: screenHeight * 0.01,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.04,
              vertical: isSmallScreen ? 10 : 14,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.25),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(isSmallScreen ? 6 : 8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.2),
                        Colors.white.withOpacity(0.08),
                      ],
                    ),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.25),
                    ),
                  ),
                  child: Image.asset(
                    AppImages.logoWithoutBackgroundImage,
                    height: isSmallScreen
                        ? screenHeight * 0.025
                        : screenHeight * 0.032,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: screenWidth * 0.03),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        context.tr('app_name'),
                        style: AppTextStyles.title18WhiteBold,
                      ),
                      Text(
                        context.tr('ai_powered_detection'),
                        style: AppTextStyles.title12White70,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.green.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.green.shade300,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        context.tr('online'),
                        style: AppTextStyles.title12White70.copyWith(
                          color: Colors.green.shade200,
                          fontSize: 11,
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
    )
        .animate()
        .fadeIn(duration: 500.ms)
        .moveY(begin: -20, end: 0, duration: 500.ms);
  }

  Widget _buildBottomNavBar(double screenWidth, double screenHeight,
      bool isSmallScreen, double bottomPadding) {
    return Container(
      margin: EdgeInsets.only(
        left: screenWidth * 0.04,
        right: screenWidth * 0.04,
        bottom: bottomPadding + (isSmallScreen ? 8 : 12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: isSmallScreen ? 65 : 72,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.18),
                  Colors.white.withOpacity(0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.25),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavBarItem(
                  icon: Icons.medical_services_rounded,
                  label: context.tr('ovarian'),
                  isSelected: _currentIndex == 0,
                  onTap: () => _onTabTapped(0),
                  selectedColor: Colors.blue.shade300,
                ),
                _NavBarItem(
                  icon: Icons.favorite_rounded,
                  label: context.tr('breast'),
                  isSelected: _currentIndex == 1,
                  onTap: () => _onTabTapped(1),
                  selectedColor: Colors.pinkAccent.shade100,
                ),
                _NavBarItem(
                  icon: Icons.settings_rounded,
                  label: context.tr('settings'),
                  isSelected: _currentIndex == 2,
                  onTap: () => _onTabTapped(2),
                  selectedColor: Colors.amber.shade300,
                ),
              ],
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 300.ms)
        .moveY(begin: 30, end: 0, duration: 600.ms, delay: 300.ms);
  }

  void _onTabTapped(int index) {
    if (_currentIndex != index) {
      setState(() {
        _currentIndex = index;
      });
    }
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedColor;

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.selectedColor,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: isSmallScreen ? 8 : 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? selectedColor.withOpacity(0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(
                  color: selectedColor.withOpacity(0.3),
                  width: 1,
                )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.15 : 1.0,
              duration: const Duration(milliseconds: 250),
              child: Icon(
                icon,
                color: isSelected
                    ? selectedColor
                    : Colors.white.withOpacity(0.5),
                size: isSmallScreen ? 22 : 24,
              ),
            ),
            SizedBox(height: isSmallScreen ? 2 : 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                color: isSelected
                    ? selectedColor
                    : Colors.white.withOpacity(0.5),
                fontSize: isSmallScreen ? 10 : 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: isSelected ? 0.3 : 0,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
