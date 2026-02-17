import 'package:detect_ovarian_cancer/core/utilies/extensions/app_extensions.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomTextFormFieldWithTitle extends StatefulWidget {
  const CustomTextFormFieldWithTitle({
    super.key,
    this.onChanged,
    this.enable = true,
    required this.hintText,
    this.title,
    this.isPassword = false,
    this.controller,
    this.enableValidator = true,
    this.maxLines = 1,
    this.prefixIcon,
    this.keyboardType,
  });
  final String hintText;
  final String? title;
  final TextInputType? keyboardType;
  final bool isPassword, enableValidator;
  final TextEditingController? controller;
  final int maxLines;
  final bool? enable;
  final IconData? prefixIcon;
  final Function(String)? onChanged;
  @override
  State<CustomTextFormFieldWithTitle> createState() =>
      _CustomTextFormFieldWithTitleState();
}

class _CustomTextFormFieldWithTitleState
    extends State<CustomTextFormFieldWithTitle> {
  bool isPassword = true;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.height < 700;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.title == null
            ? const SizedBox()
            : Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 4),
                child: Text(
                  widget.title!,
                  style: AppTextStyles.title16White70.copyWith(
                    fontSize: isSmallScreen ? 13 : 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ),
        SizedBox(height: context.screenHeight * 0.002),
        Focus(
          onFocusChange: (hasFocus) {
            setState(() {
              _isFocused = hasFocus;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: _isFocused
                  ? [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.1),
                        blurRadius: 12,
                        spreadRadius: 1,
                      ),
                    ]
                  : [],
            ),
            child: TextFormField(
              style: AppTextStyles.title18White.copyWith(
                color: Colors.white.withOpacity(0.9),
                fontSize: isSmallScreen ? 15 : 16,
              ),
              enabled: widget.enable,
              cursorColor: Colors.white,
              controller: widget.controller,
              onChanged: widget.onChanged,
              validator: widget.enableValidator
                  ? (value) =>
                      value!.isEmpty ? "Field ${widget.title} is required" : null
                  : null,
              obscureText: widget.isPassword ? isPassword : false,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              keyboardType: widget.keyboardType,
              decoration: InputDecoration(
                hintText: widget.hintText,
                filled: true,
                fillColor: _isFocused
                    ? Colors.white.withOpacity(0.12)
                    : Colors.white.withOpacity(0.08),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: context.screenWidth * 0.035,
                  vertical: isSmallScreen
                      ? context.screenHeight * 0.014
                      : context.screenHeight * 0.016,
                ),
                prefixIcon: widget.prefixIcon == null
                    ? null
                    : Padding(
                        padding: const EdgeInsets.only(left: 12, right: 8),
                        child: Icon(
                          widget.prefixIcon,
                          color: _isFocused
                              ? Colors.white.withOpacity(0.9)
                              : Colors.white.withOpacity(0.6),
                          size: isSmallScreen ? 20 : 22,
                        ),
                      ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 44,
                  minHeight: 20,
                ),
                hintStyle: AppTextStyles.title14White70.copyWith(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: isSmallScreen ? 13 : 14,
                ),
                border: _buildBorder(false),
                enabledBorder: _buildBorder(false),
                focusedBorder: _buildBorder(true),
                disabledBorder: _buildBorder(false),
                errorBorder: _buildErrorBorder(),
                focusedErrorBorder: _buildErrorBorder(),
                errorStyle: TextStyle(
                  color: Colors.red.shade300,
                  fontSize: 12,
                ),
                suffixIcon: widget.isPassword
                    ? IconButton(
                        onPressed: () {
                          setState(() {
                            isPassword = !isPassword;
                          });
                        },
                        icon: Icon(
                          isPassword ? Icons.visibility_off : Icons.visibility,
                          color: Colors.white.withOpacity(0.6),
                          size: isSmallScreen ? 20 : 22,
                        ),
                      )
                    : null,
              ),
              textAlignVertical: TextAlignVertical.center,
              maxLines: widget.maxLines,
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _buildBorder(bool focused) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
        color: focused
            ? Colors.white.withOpacity(0.5)
            : Colors.white.withOpacity(0.2),
        width: focused ? 1.5 : 1,
      ),
    );
  }

  OutlineInputBorder _buildErrorBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
        color: Colors.red.shade300.withOpacity(0.7),
        width: 1,
      ),
    );
  }
}
