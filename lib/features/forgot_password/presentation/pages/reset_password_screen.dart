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
import '../cubit/forgot_password_cubit.dart';
import '../cubit/forgot_password_state.dart';

class ResetPasswordScreen extends StatelessWidget {
  final String token;
  const ResetPasswordScreen({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ForgotPasswordCubit(
        AuthRepositoryImpl(AuthRemoteDatasource(ApiService())),
      ),
      child: _ResetPasswordView(token: token),
    );
  }
}

class _ResetPasswordView extends StatefulWidget {
  final String token;
  const _ResetPasswordView({required this.token});

  @override
  State<_ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<_ResetPasswordView> {
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _newPassCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordSuccess) context.go(AppRoutes.login);
        if (state is ForgotPasswordFailure) {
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
                  const SizedBox(height: 24),
                  const AnimatedEntrance(
                    delay: Duration(milliseconds: 80),
                    child: AuthLogoHeader(size: 130),
                  ),
                  const SizedBox(height: 32),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 160),
                    child: Column(
                      children: [
                        Center(
                          child: Text(
                            l.reset_password_title,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            l.reset_password_subtitle,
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
                  const SizedBox(height: 32),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 250),
                    child: AuthTextField(
                      label: l.reset_password_new_label,
                      hint: l.login_password_placeholder,
                      controller: _newPassCtrl,
                      isPassword: true,
                      validator: (v) => (v == null || v.length < 8)
                          ? l.reset_password_min_length
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 310),
                    child: AuthTextField(
                      label: l.signup_confirm_password_label,
                      hint: l.login_password_placeholder,
                      controller: _confirmPassCtrl,
                      isPassword: true,
                      validator: (v) => v != _newPassCtrl.text
                          ? l.signup_password_mismatch
                          : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 370),
                    child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                      builder: (context, state) {
                        return ElevatedButton(
                          onPressed: state is ForgotPasswordLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    context
                                        .read<ForgotPasswordCubit>()
                                        .resetPassword(
                                          token: widget.token,
                                          newPassword: _newPassCtrl.text,
                                        );
                                  }
                                },
                          child: state is ForgotPasswordLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: AppColors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  l.reset_password_confirm,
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
