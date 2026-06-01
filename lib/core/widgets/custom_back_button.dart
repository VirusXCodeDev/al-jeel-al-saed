import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const CustomBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Padding(
      padding: EdgeInsets.only(right: isRtl ? 8.w : 0 ,left: isRtl ? 0 : 8.w),
      child: GestureDetector(
        onTap: onPressed ?? () => context.pop(),
        child: Container(
          width: 34.w,
          height: 34.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.strokeColor,
              width: 1.2,
            ),
            color: AppColors.white,
          ),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 13.w,
            color: AppColors.textColor,
          ),
        ),
      ),
    );
  }
}
