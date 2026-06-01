import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../localizations/generated/l10n.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/images.dart';
import '../utils/text_styles.dart';

class GuestLoginView extends StatelessWidget {
  final Widget? bottomSection;

  const GuestLoginView({super.key, this.bottomSection});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    final navBarHeight = kBottomNavigationBarHeight + MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(32.w, 32.h, 32.w, navBarHeight + 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Image.asset(
                  AppImages.logo,
                  width: 130.w,
                  height: 130.w,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 20.h),
              Center(
                child: Text(
                  s.sign_in,
                  style: monsterBold(context).copyWith(
                    fontSize: Dimensions.fontSize22,
                    color: AppColors.textColor,
                  ),
                ),
              ),
              SizedBox(height: 28.h),
              ElevatedButton(
                onPressed: () => context.push(AppRoutes.onboarding),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  s.sign_in,
                  style: monsterSemiBold(context).copyWith(
                    fontSize: Dimensions.fontSize15,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              OutlinedButton(
                onPressed: () => context.push(AppRoutes.onboarding),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: AppColors.strokeColor,
                    width: 1.2,
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  s.sign_up,
                  style: monsterSemiBold(context).copyWith(
                    fontSize: Dimensions.fontSize15,
                    color: AppColors.descriptionColor,
                  ),
                ),
              ),
              if (bottomSection != null) ...[
                SizedBox(height: 32.h),
                bottomSection!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
