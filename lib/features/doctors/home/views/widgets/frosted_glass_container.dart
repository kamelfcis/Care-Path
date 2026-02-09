import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';

class FrostedGlassContainer extends StatelessWidget {
  const FrostedGlassContainer({
    super.key,
    required this.child,
    this.hpadding,
    this.vpadding,
  });
  final Widget child;
  final double? hpadding;
  final double? vpadding;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      padding: EdgeInsets.symmetric(
        horizontal: hpadding ?? SizeConfig.width * 0.055,
        vertical: vpadding ?? SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        color: AppColors.kPrimaryContainerColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withOpacity(0.5),
        ),
      ),
      child: child,
    );
  }
}
