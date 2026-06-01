// glass_back_button.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';

class BackButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? iconColor;
  final double? size;
  final double? iconSize;
  final EdgeInsets? margin;
  final bool withBackground;
  final Color? borderColor;
  final Color? backgroundColor;
  final double borderWidth;
  final double blurIntensity;
  final double backgroundOpacity;
  final double borderOpacity;

  const BackButtonWidget({
    super.key,
    this.onPressed,
    this.iconColor,
    this.size,
    this.iconSize,
    this.margin,
    this.withBackground = true,
    this.borderColor,
    this.backgroundColor,
    this.borderWidth = 1.5,
    this.blurIntensity = 20.0,
    this.backgroundOpacity = 0.25,
    this.borderOpacity = 0.5,
  });

  @override
  Widget build(BuildContext context) {
    final buttonSize = size ?? 40.w;
    final buttonIconSize = iconSize ?? 15.w;
    final buttonMargin = margin ?? EdgeInsets.all(8.w);

    final Color effectiveIconColor = iconColor ?? AppColors.descriptionColor;

    final Color effectiveBorderColor =
        borderColor ?? AppColors.strokeColor.withValues(alpha: borderOpacity);

    final Color effectiveBackgroundColor = backgroundColor ??
        AppColors.background.withValues(alpha: backgroundOpacity * 2.5);

    Widget glassButton = Container(
      width: buttonSize,
      height: buttonSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: withBackground ? effectiveBackgroundColor : Colors.transparent,
        border: withBackground
            ? Border.all(color: effectiveBorderColor, width: borderWidth)
            : null,
        boxShadow: withBackground
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                  spreadRadius: 0,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.8),
                  blurRadius: 8,
                  spreadRadius: 1,
                  offset: const Offset(0, -2),
                ),
              ]
            : null,
      ),
      child: Center(
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: effectiveIconColor,
          size: buttonIconSize,
        ),
      ),
    );

    if (withBackground) {
      glassButton = ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blurIntensity,
            sigmaY: blurIntensity,
            tileMode: TileMode.mirror,
          ),
          child: glassButton,
        ),
      );
    }

    return Container(
      margin: buttonMargin,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed ?? () => context.pop(),
          borderRadius: BorderRadius.circular(buttonSize / 2),
          splashColor: AppColors.primary.withValues(alpha: 0.15),
          highlightColor: AppColors.primary.withValues(alpha: 0.08),
          child: glassButton,
        ),
      ),
    );
  }
}
