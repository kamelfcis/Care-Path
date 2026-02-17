import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/splash_screen_body.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/subscription_service.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
    Future.delayed(const Duration(seconds: 3), () async {
      if (!mounted) return;

      final cacheHelper = getIt<CacheHelper>();
      final supabase = getIt<SupabaseClient>();

      // Check if user has a valid Supabase session AND is marked as logged in
      final currentUser = supabase.auth.currentUser;
      final isLoggedIn = cacheHelper.isLoggedIn;
      final hasSession = currentUser != null;

      if (isLoggedIn && hasSession) {
        // User is already logged in — check subscription
        final subscriptionService = getIt<SubscriptionService>();
        final subscription = await subscriptionService
            .getActiveSubscription(currentUser.id);

        if (!mounted) return;

        if (subscription != null) {
          context.pushReplacementScreen(RouteNames.homeScreen);
        } else {
          context.pushReplacementScreen(RouteNames.subscriptionScreen);
        }
      } else if (cacheHelper.isOnBoardingSeen) {
        // Onboarding was already seen but user is not logged in — go to sign in/sign up
        if (!mounted) return;
        context.pushReplacementScreen(RouteNames.signOrGuestScreen);
      } else {
        // First time opening the app — show onboarding
        if (!mounted) return;
        context.pushReplacementScreen(RouteNames.onBoardingScreen);
      }
    });
  }
}
