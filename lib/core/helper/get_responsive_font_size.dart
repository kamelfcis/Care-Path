import 'package:detect_ovarian_cancer/app/my_app.dart';
import 'package:flutter/material.dart';

double getResponsiveFontSize({required double fontSize, BuildContext? context}) {
  double scaleFactor = getScaleFactor(context: context);
  double responsiveFontSize = fontSize * scaleFactor;
  double lowerLimit = fontSize * 0.8;
  double upperLimit = fontSize * 1.2;
  return responsiveFontSize.clamp(lowerLimit, upperLimit);
}

double getScaleFactor({BuildContext? context}) {
  double width;
  if (context != null) {
    width = MediaQuery.of(context).size.width;
  } else {
    final navigatorContext = navigatorKey.currentContext;
    if (navigatorContext != null) {
      width = MediaQuery.of(navigatorContext).size.width;
    } else {
      return 1.0; // Default scale factor
    }
  }
  
  if (width < 600) {
    return width / 400;
  } else if (width < 900) {
    return width / 700;
  } else {
    return width / 1000;
  }
}
