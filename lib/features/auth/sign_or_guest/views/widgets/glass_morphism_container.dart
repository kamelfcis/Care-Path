import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'dart:ui';
import 'package:flutter/material.dart';

class GlassMorphismContainer extends StatelessWidget {
  const GlassMorphismContainer({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
  });

  final Widget child;
  final EdgeInsets? padding;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(borderRadius ?? 35),
        topRight: Radius.circular(borderRadius ?? 35),
        bottomLeft: Radius.circular(borderRadius ?? 35),
        bottomRight: Radius.circular(borderRadius ?? 35),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: padding ??
              EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.06,
                vertical: SizeConfig.height * 0.03,
              ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.3),
                Colors.white.withOpacity(0.2),
              ],
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(borderRadius ?? 35),
              topRight: Radius.circular(borderRadius ?? 35),
              bottomLeft: Radius.circular(borderRadius ?? 35),
              bottomRight: Radius.circular(borderRadius ?? 35),
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.4),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 30,
                offset: const Offset(0, 15),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, -5),
                spreadRadius: 0,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

