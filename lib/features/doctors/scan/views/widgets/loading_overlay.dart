import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:detect_ovarian_cancer/core/utilies/assets/lotties/app_lotties.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';

class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final Color overlayColor;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 0.7),
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: Container(
              color: overlayColor,
              child: Center(
                child: Lottie.asset(
                  AppLotties.fastLottie,
                  width: SizeConfig.width * 0.6,
                  height: SizeConfig.height * 0.4,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
