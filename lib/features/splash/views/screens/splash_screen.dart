import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/splash_screen_body.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SplashScreenBody(),
    );
  }

  void _navigateToNextScreen() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      context.pushReplacementScreen(RouteNames.onBoardingScreen);
    });
  }
}
