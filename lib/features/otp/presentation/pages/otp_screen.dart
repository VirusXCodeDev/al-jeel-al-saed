import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import 'package:app/core/widgets/auth_logo_header.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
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
                child: Column(
                  children: [
                    const Text(
                      'التحقق من الرمز',
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'أدخل الرمز المرسل إلى ${widget.phoneNumber}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 13,
                        color: AppColors.descriptionColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 250),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (i) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: TextField(
                          controller: _controllers[i],
                          focusNode: _focusNodes[i],
                          maxLength: 1,
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textColor,
                          ),
                          decoration: InputDecoration(
                            counterText: '',
                            filled: true,
                            fillColor: AppColors.fillColor,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                  color: AppColors.strokeColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: AppColors.primary,
                                width: 2,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                  color: AppColors.strokeColor),
                            ),
                          ),
                          onChanged: (v) {
                            if (v.isNotEmpty && i < 3) {
                              _focusNodes[i + 1].requestFocus();
                            } else if (v.isEmpty && i > 0) {
                              _focusNodes[i - 1].requestFocus();
                            }
                            setState(() {});
                          },
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 320),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'لم تستلم الرمز؟ ',
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 13,
                        color: AppColors.descriptionColor,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'إعادة الإرسال',
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 13,
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 380),
                child: ElevatedButton(
                  onPressed:
                      _otp.length == 4 ? () => context.go(AppRoutes.home) : null,
                  child: const Text(
                    'التحقق',
                    style: TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
