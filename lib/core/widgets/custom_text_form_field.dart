import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/text_styles.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData? prefixIcon;
  final String? prefixSvg;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  final bool readOnly;
  final String? errorText;
  final double? width;
  final double? height;
  final double borderRadius;
  final Color? backgroundColor;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final Function(String)? onChanged;
  final int maxLines;
  final TextAlign textAlign;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.prefixIcon,
    this.prefixSvg,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onTap,
    this.readOnly = false,
    this.errorText,
    this.width,
    this.height,
    this.borderRadius = Dimensions.radius10,
    this.backgroundColor,
    this.textInputAction,
    this.focusNode,
    this.onChanged,
    this.maxLines = 1,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    final fillColor = backgroundColor ?? AppColors.fillColor;

    final borderColor = errorText != null
        ? AppColors.error
        : AppColors.strokeColor;

    const hintColor = AppColors.descriptionColor;
    const labelColor = AppColors.descriptionColor;
    const textColor = AppColors.textColor;
    const iconColor = AppColors.primary;

    return SizedBox(
      width: width,
      height: height,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        validator: validator,
        onTap: onTap,
        readOnly: readOnly,
        onChanged: onChanged,
        maxLines: maxLines,
        textAlign: textAlign,
        cursorColor: AppColors.primary,
        style: monsterMedium(context).copyWith(
          fontSize: Dimensions.fontSize14,
          color: textColor,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: monsterMedium(context).copyWith(
            fontSize: Dimensions.fontSize14,
            color: hintColor,
          ),
          labelText: hintText,
          labelStyle: monsterMedium(context).copyWith(
            fontSize: Dimensions.fontSize14,
            color: labelColor,
          ),
          floatingLabelStyle: monsterMedium(context).copyWith(
            fontSize: Dimensions.fontSize12,
            color: AppColors.primary,
          ),
          prefixIcon: prefixSvg != null
              ? Padding(
                  padding: EdgeInsets.all(12.w),
                  child: SvgPicture.asset(
                    prefixSvg!,
                    width: 20.w,
                    height: 20.w,
                    colorFilter: const ColorFilter.mode(iconColor, BlendMode.srcIn),
                  ),
                )
              : prefixIcon != null
                  ? Icon(prefixIcon, color: iconColor, size: 20.w)
                  : null,
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: fillColor,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 14.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            borderSide: BorderSide(color: borderColor, width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            borderSide: BorderSide(color: borderColor, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            borderSide: const BorderSide(color: AppColors.error, width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            borderSide: const BorderSide(color: AppColors.error, width: 2),
          ),
          errorText: errorText,
          errorStyle: monsterRegular(context).copyWith(
            fontSize: Dimensions.fontSize12,
            color: AppColors.error,
          ),
        ),
      ),
    );
  }
}
