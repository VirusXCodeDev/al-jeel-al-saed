import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import 'package:app/core/widgets/auth_logo_header.dart';
import 'package:app/core/widgets/auth_text_field.dart';
import 'package:app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:app/features/auth/data/repositories/auth_repository_impl.dart';
import '../cubit/forgot_password_cubit.dart';
import '../cubit/forgot_password_state.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ForgotPasswordCubit(
        AuthRepositoryImpl(AuthRemoteDatasource(ApiService())),
      ),
      child: const _ForgotPasswordView(),
    );
  }
}

class _ForgotPasswordView extends StatefulWidget {
  const _ForgotPasswordView();

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  final _emailCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(S.of(context).forgot_password_sent),
              backgroundColor: AppColors.success,
            ),
          );
          context.pop();
        }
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
                            l.forgot_password,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Center(
                          child: Text(
                            l.forgot_password_subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 13,
                              color: AppColors.descriptionColor,
                              height: 1.6,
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
                      label: l.email_hint,
                      hint: l.login_email_hint,
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? l.common_required : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 320),
                    child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                      builder: (context, state) {
                        return ElevatedButton(
                          onPressed: state is ForgotPasswordLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    context
                                        .read<ForgotPasswordCubit>()
                                        .sendResetLink(
                                          email: _emailCtrl.text.trim(),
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
                                  l.forgot_password_send,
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
