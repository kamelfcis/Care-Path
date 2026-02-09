import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomLoadingIndicator extends StatelessWidget {
  const CustomLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.threeArchedCircle(
      color: Colors.white,
      size: SizeConfig.width * 0.15,
    );
  }
}
