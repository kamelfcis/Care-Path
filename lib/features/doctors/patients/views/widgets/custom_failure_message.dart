import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomFailureMesage extends StatelessWidget {
  const CustomFailureMesage({
    super.key,
    required this.errorMessage,
  });
  final String errorMessage; 
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: Colors.red, size: SizeConfig.width * 0.1),
          SizedBox(height: SizeConfig.height * 0.02),
          Text( 
            errorMessage,
            style: AppTextStyles.title20WhiteBold,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
