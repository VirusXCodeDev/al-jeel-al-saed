import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/text_styles.dart';

class CustomAlertDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;
  final IconData? icon;
  final bool isDestructive;

  const CustomAlertDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmText,
    required this.cancelText,
    required this.onConfirm,
    this.onCancel,
    this.icon,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = isDestructive ? AppColors.error : AppColors.primary;

    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 28.w),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radius20.r),
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 40,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Dimensions.radius20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Accent header strip ──────────────────────────────────────
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 22.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDestructive
                        ? [
                            AppColors.error.withValues(alpha: 0.18),
                            AppColors.error.withValues(alpha: 0.06),
                          ]
                        : [
                            AppColors.primary.withValues(alpha: 0.14),
                            AppColors.primary.withValues(alpha: 0.03),
                          ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    if (icon != null) ...[
                      Container(
                        width: 56.w,
                        height: 56.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: accentColor.withValues(alpha: 0.12),
                          border: Border.all(
                            color: accentColor.withValues(alpha: 0.3),
                            width: 1.5,
                          ),
                        ),
                        child: Icon(icon, size: 26.sp, color: accentColor),
                      ),
                      SizedBox(height: 12.h),
                    ],
                    Text(
                      title,
                      style: monsterBold(context).copyWith(
                        fontSize: Dimensions.fontSize17,
                        color: isDestructive
                            ? AppColors.error
                            : AppColors.textColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              // ── Body ────────────────────────────────────────────────────
              Padding(
                padding: EdgeInsets.fromLTRB(22.w, 16.h, 22.w, 22.h),
                child: Column(
                  children: [
                    Text(
                      message,
                      style: monsterRegular(context).copyWith(
                        fontSize: Dimensions.fontSize13,
                        color: AppColors.descriptionColor,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 22.h),

                    // ── Side-by-side buttons ─────────────────────────────
                    Row(
                      children: [
                        // Cancel
                        Expanded(
                          child: GestureDetector(
                            onTap: onCancel ?? () => Navigator.pop(context),
                            child: Container(
                              height: 46.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(Dimensions.radius12.r),
                                color: AppColors.fillColor,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                cancelText,
                                style: monsterMedium(context).copyWith(
                                  fontSize: Dimensions.fontSize14,
                                  color: AppColors.descriptionColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        // Confirm
                        Expanded(
                          child: GestureDetector(
                            onTap: onConfirm,
                            child: Container(
                              height: 46.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(Dimensions.radius12.r),
                                color: accentColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: accentColor.withValues(alpha: 0.35),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                confirmText,
                                style: monsterSemiBold(context).copyWith(
                                  fontSize: Dimensions.fontSize14,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
