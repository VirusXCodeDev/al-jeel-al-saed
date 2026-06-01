import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/text_styles.dart';

class CustomButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String buttonText;
  final Color? backgroundColor;
  final Color? fontColor;
  final double? width;
  final double? height;
  final double? radius;
  final bool isLoading;
  final Color? loadingColor;
  final double? loadingSize;
  final TextStyle? textStyle;
  final bool animateShrink;
  final bool isOutlined;

  const CustomButtonWidget({
    super.key,
    required this.onPressed,
    required this.buttonText,
    this.backgroundColor,
    this.fontColor,
    this.width,
    this.height,
    this.radius,
    this.isLoading = false,
    this.loadingColor,
    this.loadingSize,
    this.textStyle,
    this.animateShrink = false,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color bgColor = backgroundColor ??
        (isOutlined ? Colors.transparent : AppColors.primary);

    final Color textColor = fontColor ??
        (isOutlined ? AppColors.primary : AppColors.white);

    final double btnRadius = radius ?? Dimensions.radius12;

    if (isOutlined) {
      return AnimatedContainer(
        duration: animateShrink && isLoading
            ? const Duration(milliseconds: 300)
            : Duration.zero,
        width: animateShrink && isLoading ? 56.w : width ?? double.infinity,
        height: height ?? 52.h,
        child: OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor,
            side: BorderSide(color: textColor, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(btnRadius.r),
            ),
            minimumSize: Size(width ?? double.infinity, height ?? 52.h),
            padding: EdgeInsets.zero,
          ),
          child: _buildChild(context, textColor),
        ),
      );
    }

    return AnimatedContainer(
      duration: animateShrink && isLoading
          ? const Duration(milliseconds: 300)
          : Duration.zero,
      width: animateShrink && isLoading ? 56.w : width ?? double.infinity,
      height: height ?? 52.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          disabledBackgroundColor: AppColors.strokeColor,
          minimumSize: Size(width ?? double.infinity, height ?? 52.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(btnRadius.r),
          ),
          padding: EdgeInsets.zero,
          elevation: 0,
        ),
        child: _buildChild(context, textColor),
      ),
    );
  }

  Widget _buildChild(BuildContext context, Color textColor) {
    if (isLoading) {
      return SpinKitFadingCircle(
        color: loadingColor ?? AppColors.primary,
        size: loadingSize ?? 28.h,
      );
    }
    return Text(
      buttonText,
      style: textStyle ??
          monsterMedium(context).copyWith(
            fontSize: Dimensions.fontSize16,
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
    );
  }
}
