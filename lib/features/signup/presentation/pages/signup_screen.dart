import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import 'package:app/core/widgets/auth_logo_header.dart';
import 'package:app/core/widgets/auth_text_field.dart';
import 'package:app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:app/features/auth/data/repositories/auth_repository_impl.dart';
import '../cubit/signup_cubit.dart';
import '../cubit/signup_state.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignupCubit(
        AuthRepositoryImpl(AuthRemoteDatasource(ApiService())),
      ),
      child: const _SignupView(),
    );
  }
}

class _SignupView extends StatefulWidget {
  const _SignupView();

  @override
  State<_SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<_SignupView> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _agreedToTerms = false;
  String? _selectedAccountType;

  static const _accountTypes = [
    ('TEACHER', 'مدرس', Icons.school_outlined),
    ('STUDENT', 'طالب', Icons.person_outlined),
    ('DRIVER', 'سائق', Icons.directions_bus_outlined),
    ('PARENT', 'ولي أمر', Icons.family_restroom_outlined),
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupCubit, SignupState>(
      listener: (context, state) {
        if (state is SignupSuccess) context.go(AppRoutes.home);
        if (state is SignupFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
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
                  const AnimatedEntrance(
                    delay: Duration(milliseconds: 80),
                    child: AuthLogoHeader(size: 100),
                  ),
                  const SizedBox(height: 20),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 150),
                    child: const Column(
                      children: [
                        Center(
                          child: Text(
                            'إنشاء حساب جديد',
                            style: TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),
                        SizedBox(height: 6),
                        Center(
                          child: Text(
                            'انضم إلينا وابدأ رحلتك التعليمية',
                            style: TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 13,
                              color: AppColors.descriptionColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'نوع الحساب',
                          style: TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textColor,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: _accountTypes.map((type) {
                            final isSelected = _selectedAccountType == type.$1;
                            return Expanded(
                              child: GestureDetector(
                                onTap: () => setState(
                                    () => _selectedAccountType = type.$1),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  margin: EdgeInsets.only(
                                    left: type.$1 == _accountTypes.first.$1
                                        ? 0
                                        : 6,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.primary.withOpacity(0.08)
                                        : AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.strokeColor,
                                      width: isSelected ? 1.5 : 1,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        type.$3,
                                        color: isSelected
                                            ? AppColors.primary
                                            : AppColors.descriptionColor,
                                        size: 22,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        type.$2,
                                        style: TextStyle(
                                          fontFamily: AppConstants.fontFamily,
                                          fontSize: 11,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.w400,
                                          color: isSelected
                                              ? AppColors.primary
                                              : AppColors.descriptionColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 260),
                    child: AuthTextField(
                      label: 'الاسم الكامل',
                      hint: 'أسماء عبدالوكيل',
                      controller: _nameCtrl,
                      validator: (v) =>
                          (v == null || v.length < 2) ? 'مطلوب' : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 310),
                    child: AuthTextField(
                      label: 'البريد الإلكتروني',
                      hint: 'Examble@gmail.com',
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'مطلوب' : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 356),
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
                              child: TextFormField(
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
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12),
                              decoration: BoxDecoration(
                                color: AppColors.fillColor,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: AppColors.strokeColor),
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
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 400),
                    child: AuthTextField(
                      label: 'كلمة المرور',
                      hint: '••••••••',
                      controller: _passCtrl,
                      isPassword: true,
                      validator: (v) => (v == null || v.length < 8)
                          ? 'يجب أن تكون 8 أحرف على الأقل'
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 440),
                    child: Row(
                      children: [
                        Checkbox(
                          value: _agreedToTerms,
                          onChanged: (v) =>
                              setState(() => _agreedToTerms = v ?? false),
                          activeColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        Flexible(
                          child: RichText(
                            text: const TextSpan(
                              text: 'أوافق على ',
                              style: TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 12,
                                color: AppColors.descriptionColor,
                              ),
                              children: [
                                TextSpan(
                                  text: 'الشروط والأحكام',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(text: ' و '),
                                TextSpan(
                                  text: 'سياسة الخصوصية',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 480),
                    child: BlocBuilder<SignupCubit, SignupState>(
                      builder: (context, state) {
                        final canSubmit = _agreedToTerms &&
                            _selectedAccountType != null &&
                            state is! SignupLoading;
                        return ElevatedButton(
                          onPressed: canSubmit
                              ? () {
                                  if (_formKey.currentState!.validate()) {
                                    context.read<SignupCubit>().signup(
                                          email: _emailCtrl.text.trim(),
                                          name: _nameCtrl.text.trim(),
                                          password: _passCtrl.text,
                                          accountType:
                                              _selectedAccountType!,
                                        );
                                  }
                                }
                              : null,
                          child: state is SignupLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: AppColors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  'التسجيل',
                                  style: TextStyle(
                                    fontFamily: AppConstants.fontFamily,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 510),
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          text: 'لديك حساب بالفعل؟ ',
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            color: AppColors.descriptionColor,
                          ),
                          children: [
                            WidgetSpan(
                              child: GestureDetector(
                                onTap: () => context.push(AppRoutes.login),
                                child: const Text(
                                  'سجل الدخول',
                                  style: TextStyle(
                                    fontFamily: AppConstants.fontFamily,
                                    fontSize: 14,
                                    color: AppColors.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
