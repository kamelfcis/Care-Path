import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/widgets/sign_or_guest_screen_body.dart';
import 'package:detect_ovarian_cancer/features/splash/views/widgets/gradient_body.dart';
import 'package:flutter/material.dart';

class SignOrGuestScreen extends StatelessWidget {
  const SignOrGuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBody(
        child: SignOrGuestScreenBody(),
      ),
    );
  }
}

