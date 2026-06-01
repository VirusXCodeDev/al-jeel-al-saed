import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import 'package:app/core/widgets/auth_logo_header.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final _phoneCtrl = TextEditingController();

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              AnimatedEntrance(
                child: Align(
                  alignment: AlignmentDirectional.topEnd,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_forward_rounded,
                      color: AppColors.textColor,
                    ),
                    onPressed: () => context.pop(),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const AnimatedEntrance(
                delay: Duration(milliseconds: 80),
                child: AuthLogoHeader(size: 130),
              ),
              const SizedBox(height: 32),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 160),
                child: const Column(
                  children: [
                    Center(
                      child: Text(
                        'مرحباً بعودتك',
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Center(
                      child: Text(
                        'أدخل رقم هاتفك لإرسال رمز التحقق',
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 14,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 240),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'رقم الهاتف',
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _phoneCtrl,
                            keyboardType: TextInputType.phone,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 14,
                              color: AppColors.textColor,
                            ),
                            decoration: const InputDecoration(
                              hintText: '05*********',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          height: 56,
                          padding:
                              const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: AppColors.fillColor,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.strokeColor),
                          ),
                          child: const Row(
                            children: [
                              Text(
                                '966',
                                style: TextStyle(
                                  fontFamily: AppConstants.fontFamily,
                                  fontSize: 14,
                                  color: AppColors.textColor,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: AppColors.descriptionColor,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 310),
                child: ElevatedButton(
                  onPressed: () =>
                      context.push(AppRoutes.otp, extra: _phoneCtrl.text),
                  child: const Text(
                    'إرسال رمز تحقق',
                    style: TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 360),
                child: const Row(
                  children: [
                    Expanded(child: Divider(color: AppColors.strokeColor)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'أو',
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 14,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: AppColors.strokeColor)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 400),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => context.push(AppRoutes.login),
                    child: const Text(
                      'تسجيل الدخول بالبريد الإلكتروني',
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
