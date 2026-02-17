import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomElevatedButtonWithIcon extends StatefulWidget {
  const CustomElevatedButtonWithIcon({
    super.key,
    required this.title,
    this.onPressed,
    this.icon,
    this.textStyle,
    this.image,
    this.backgroundColor,
    this.iconAlignment,
    this.height,
    this.width,
  });

  final String title;
  final Function()? onPressed;
  final TextStyle? textStyle;
  final String? image;
  final IconData? icon;
  final Color? backgroundColor;
  final IconAlignment? iconAlignment;
  final double? height, width;

  @override
  State<CustomElevatedButtonWithIcon> createState() =>
      _CustomElevatedButtonWithIconState();
}

class _CustomElevatedButtonWithIconState
    extends State<CustomElevatedButtonWithIcon>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.height < 700;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                AppColors.kPrimaryButtonColor,
                AppColors.kSecondButtonColor,
                AppColors.kThirdButtonColor,
                AppColors.kFourthButtonColor,
              ],
              stops: const [0.0, 0.33, 0.66, 1.0],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.kPrimaryButtonColor.withOpacity(0.4),
                blurRadius: _isPressed ? 4 : 12,
                offset: const Offset(0, 4),
                spreadRadius: _isPressed ? 0 : 1,
              ),
              BoxShadow(
                color: AppColors.kFourthButtonColor.withOpacity(0.3),
                blurRadius: _isPressed ? 4 : 16,
                offset: const Offset(0, 8),
                spreadRadius: 0,
              ),
            ],
          ),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: context.screenWidth * 0.06,
                vertical: isSmallScreen
                    ? context.screenHeight * 0.014
                    : context.screenHeight * 0.016,
              ),
              minimumSize: (widget.height != null && widget.width != null)
                  ? Size(widget.width!, widget.height!)
                  : Size(double.infinity, context.screenHeight * 0.065),
            ),
            iconAlignment: widget.iconAlignment ?? IconAlignment.end,
            onPressed: widget.onPressed,
            icon: widget.icon == null
                ? const SizedBox()
                : Icon(
                    widget.icon,
                    color: Colors.white,
                    size: SizeConfig.width * 0.055,
                  ),
            label: Text(
              widget.title,
              style: widget.textStyle ??
                  AppTextStyles.title18WhiteW500.copyWith(
                    fontSize: isSmallScreen ? 16 : 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
