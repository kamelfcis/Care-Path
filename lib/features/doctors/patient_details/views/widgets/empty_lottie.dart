import 'package:detect_ovarian_cancer/core/utilies/assets/lotties/app_lotties.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyLottie extends StatelessWidget {
  const EmptyLottie({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(AppLotties.emptyLottie, fit: BoxFit.contain),
    );
  }
}
