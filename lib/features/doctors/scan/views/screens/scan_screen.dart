import 'package:detect_ovarian_cancer/features/doctors/scan/views/widgets/scan_screen_body.dart';
import 'package:flutter/material.dart';

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScanScreenBody(),
    );
  }
}

