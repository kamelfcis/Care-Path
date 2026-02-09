import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';

class CustomVerticalDivider extends StatelessWidget {
  const CustomVerticalDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.height * 0.05,
      child: VerticalDivider(
        color: Colors.white,
      ),
    );
  }
}
