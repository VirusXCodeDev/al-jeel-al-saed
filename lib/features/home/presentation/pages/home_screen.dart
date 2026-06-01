import 'package:flutter/material.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'الصفحة الرئيسية',
          style: TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.textColor,
          ),
        ),
      ),
    );
  }
}
