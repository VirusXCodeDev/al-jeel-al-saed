import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/images.dart';
import '../utils/text_styles.dart';

class AppEmptyState extends StatelessWidget {
  final String? message;
  final String? subMessage;
  final Widget? icon;

  const AppEmptyState({
    super.key,
    this.message,
    this.subMessage,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize30.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon ??
                Image.asset(
                  AppImages.logo,
                  width: 100.w,
                  height: 100.w,
                  color: AppColors.primary.withValues(alpha: 0.6),
                ),
            SizedBox(height: Dimensions.paddingSize20.h),
            if (message != null)
              Text(
                message!,
                textAlign: TextAlign.center,
                style: monsterSemiBold(context).copyWith(
                  fontSize: Dimensions.fontSize16,
                  color: AppColors.textColor,
                ),
              ),
            if (subMessage != null) ...[
              SizedBox(height: Dimensions.paddingSize10.h),
              Text(
                subMessage!,
                textAlign: TextAlign.center,
                style: monsterRegular(context).copyWith(
                  fontSize: Dimensions.fontSize13,
                  color: AppColors.descriptionColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
