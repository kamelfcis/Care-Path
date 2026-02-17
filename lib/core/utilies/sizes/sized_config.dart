import 'package:detect_ovarian_cancer/app/my_app.dart';
import 'package:flutter/material.dart';

class SizeConfig {
  static double get width {
    final context = navigatorKey.currentContext;
    if (context != null) {
      return MediaQuery.of(context).size.width;
    }
    return 400.0; // Default fallback
  }

  static double get height {
    final context = navigatorKey.currentContext;
    if (context != null) {
      return MediaQuery.of(context).size.height;
    }
    return 800.0; // Default fallback
  }

  static void init(BuildContext context) {
    // Kept for backward compatibility, but now uses getters
  }
}
