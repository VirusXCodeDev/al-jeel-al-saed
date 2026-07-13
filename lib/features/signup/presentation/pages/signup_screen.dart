import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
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
  final String accountType;
  const SignupScreen({super.key, required this.accountType});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignupCubit(
        AuthRepositoryImpl(AuthRemoteDatasource(ApiService())),
      ),
      child: _SignupView(accountType: accountType),
    );
  }
}

class _SignupView extends StatefulWidget {
  final String accountType;
  const _SignupView({required this.accountType});

  @override
  State<_SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<_SignupView> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return BlocListener<SignupCubit, SignupState>(
      listener: (context, state) {
        if (state is SignupSuccess) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                l.signup_success_title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textColor,
                ),
              ),
              content: Text(
                state.message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  color: AppColors.descriptionColor,
                  height: 1.6,
                ),
              ),
              actionsAlignment: MainAxisAlignment.center,
              actions: [
                ElevatedButton(
                  onPressed: () => context.go(AppRoutes.login),
                  child: Text(
                    l.signup_login_link,
                    style: const TextStyle(fontFamily: AppConstants.fontFamily),
                  ),
                ),
              ],
            ),
          );
        }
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
                    child: Column(
                      children: [
                        Center(
                          child: Text(
                            l.signup_title,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Center(
                          child: Text(
                            l.signup_subtitle,
                            style: const TextStyle(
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
                    child: AuthTextField(
                      label: l.signup_full_name_label,
                      hint: l.signup_full_name_hint,
                      controller: _nameCtrl,
                      validator: (v) =>
                          (v == null || v.length < 2) ? l.common_required : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 260),
                    child: AuthTextField(
                      label: l.email_hint,
                      hint: l.login_email_hint,
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 310),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.phone_login_label,
                          style: const TextStyle(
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
                                decoration: InputDecoration(
                                  hintText: l.signup_phone_hint,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              height: 56,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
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
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 356),
                    child: AuthTextField(
                      label: l.password_hint,
                      hint: l.login_password_placeholder,
                      controller: _passCtrl,
                      isPassword: true,
                      validator: (v) => (v == null || v.length < 8)
                          ? l.signup_password_min_length
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 400),
                    child: AuthTextField(
                      label: l.signup_confirm_password_label,
                      hint: l.login_password_placeholder,
                      controller: _confirmPassCtrl,
                      isPassword: true,
                      validator: (v) => v != _passCtrl.text
                          ? l.signup_password_mismatch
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
                            text: TextSpan(
                              text: l.signup_terms_agree,
                              style: const TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 12,
                                color: AppColors.descriptionColor,
                              ),
                              children: [
                                TextSpan(
                                  text: l.signup_terms,
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(text: l.signup_and),
                                TextSpan(
                                  text: l.signup_privacy,
                                  style: const TextStyle(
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
                        final canSubmit =
                            _agreedToTerms && state is! SignupLoading;
                        return ElevatedButton(
                          onPressed: canSubmit
                              ? () {
                                  if (_formKey.currentState!.validate()) {
                                    final email = _emailCtrl.text.trim();
                                    final phone = _phoneCtrl.text.trim();
                                    final method =
                                        email.isNotEmpty ? 'EMAIL' : 'PHONE';
                                    context.read<SignupCubit>().signup(
                                          name: _nameCtrl.text.trim(),
                                          password: _passCtrl.text,
                                          confirmPassword: _confirmPassCtrl.text,
                                          accountType: widget.accountType,
                                          loginMethod: method,
                                          email: email.isNotEmpty ? email : null,
                                          phoneNumber:
                                              phone.isNotEmpty ? phone : null,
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
                              : Text(
                                  l.signup_button,
                                  style: const TextStyle(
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
                          text: l.signup_have_account,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            color: AppColors.descriptionColor,
                          ),
                          children: [
                            WidgetSpan(
                              child: GestureDetector(
                                onTap: () => context.push(AppRoutes.login),
                                child: Text(
                                  l.signup_login_link,
                                  style: const TextStyle(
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
