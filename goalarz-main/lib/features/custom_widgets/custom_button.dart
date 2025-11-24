import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;
  final bool isLoading;
  final double fontSize;
  final double height;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final double borderWidth;
  final double borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.isLoading = false,
    this.fontSize = 16,
    this.height = 55,
    this.color,
    this.textColor,
    this.borderColor,
    this.borderWidth = 1.2,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    // الألوان الافتراضية من AppColors
    final Color effectiveColor = color ?? AppColors.primary;
    final Color effectiveTextColor =
        textColor ?? (isOutlined ? AppColors.textDark : AppColors.textBlack);
    final Color effectiveBorderColor =
        borderColor ?? (isOutlined ? AppColors.borderLight : Colors.transparent);

    return SizedBox(
      width: double.infinity,
      height: height,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: isOutlined
            ? OutlinedButton(
          key: const ValueKey("outlined"),
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: effectiveBorderColor, width: borderWidth),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            minimumSize: Size(double.infinity, height),
            maximumSize: Size(double.infinity, height),
          ),
          child: isLoading
              ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: AppColors.textDark,
            ),
          )
              : Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: effectiveTextColor,
            ),
          ),
        )
            : ElevatedButton(
          key: const ValueKey("filled"),
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: effectiveColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            elevation: 0,
            side: BorderSide(color: effectiveBorderColor, width: borderWidth),
            minimumSize: Size(double.infinity, height),
            maximumSize: Size(double.infinity, height),
          ),
          child: isLoading
              ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: AppColors.textBlack,
            ),
          )
              : Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: effectiveTextColor,
            ),
          ),
        ),
      ),
    );
  }
}
