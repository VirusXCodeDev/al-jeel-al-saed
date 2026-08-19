import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/database/accounts_database.dart';
import 'package:app/core/helpers/cache_helper.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/services/biometric_service.dart';
import 'package:app/core/services/secure_storage_service.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/account_picker_sheet.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import 'package:app/core/widgets/auth_logo_header.dart';
import 'package:app/core/widgets/auth_text_field.dart';
import 'package:app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:app/features/auth/data/repositories/auth_repository_impl.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';
import 'package:app/core/localizations/generated/l10n.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(
        AuthRepositoryImpl(AuthRemoteDatasource(ApiService())),
      ),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  IconData? _biometricIcon;

  @override
  void initState() {
    super.initState();
    _initBiometric();
  }

  Future<void> _initBiometric() async {
    final icon = await BiometricService.biometricButtonIcon();
    if (mounted) setState(() => _biometricIcon = icon);
  }

  Future<void> _loginWithBiometric() async {
    final biometricPrompt = S.of(context).login_biometric_prompt;
    final biometricReLink = S.of(context).login_biometric_re_link;
    final accounts = await AccountsDatabase.getAccounts();
    if (!mounted) return;

    if (accounts.isEmpty) {
      // Biometric is enabled but no saved accounts — DB was wiped (schema upgrade).
      // Reset state so the button disappears and the user re-enables after logging in normally.
      await BiometricService.setEnabled(false);
      if (!mounted) return;
      setState(() => _biometricIcon = null);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(biometricPrompt)),
      );
      return;
    }

    SavedAccount? selected;
    if (accounts.length == 1) {
      selected = accounts.first;
    } else {
      selected = await showModalBottomSheet<SavedAccount>(
        context: context,
        backgroundColor: AppColors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (_) => AccountPickerSheet(accounts: accounts),
      );
    }
    if (!mounted || selected == null) return;

    final messenger = ScaffoldMessenger.of(context);
    final ok = await BiometricService.authenticate(
      onError: (msg) => messenger.showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: AppColors.error),
      ),
    );
    if (!mounted || !ok) return;

    final password =
        await SecureStorageService.getBiometricPassword(selected.email);
    if (!mounted) return;
    if (password == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(biometricReLink)),
      );
      return;
    }

    try {
      await AuthRepositoryImpl(AuthRemoteDatasource(ApiService())).login(
        email: selected.email,
        password: password,
      );
      await AccountsDatabase.saveAccount(
        selected.copyWith(lastUsedAt: DateTime.now().millisecondsSinceEpoch),
      );
      if (mounted) context.go(AppRoutes.roleLoader);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(ApiError.messageFrom(e)),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _showEmailVerificationDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: AppColors.white,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mark_email_unread_rounded,
                  color: AppColors.primary,
                  size: 34,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'تأكيد البريد الإلكتروني',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textColor,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  color: AppColors.descriptionColor,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text(
                    'حسناً',
                    style: TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 15,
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

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) async {
        if (state is LoginSuccess) {
          final available = await BiometricService.isAvailable();
          if (!context.mounted) return;
          final email = _emailCtrl.text.trim();
          final password = _passCtrl.text;
          if (available && BiometricService.isEnabled()) {
            // Biometric already enabled — refresh the saved account and password
            // so the biometric button always has up-to-date credentials in DB.
            final userData = CacheHelper.getUserData();
            await SecureStorageService.saveBiometricPassword(email, password);
            await AccountsDatabase.saveAccount(SavedAccount(
              email: email,
              name: userData?['name'] as String?,
              avatarUrl: userData?['image'] as String?,
              role: userData?['role'] as String?,
              lastUsedAt: DateTime.now().millisecondsSinceEpoch,
            ));
            if (!context.mounted) return;
            context.go(AppRoutes.roleLoader);
          } else if (available && !BiometricService.isEnabled()) {
            // Navigate to role loader; home screen will show the setup dialog
            // after it finishes loading so the user sees the app before the prompt.
            await SecureStorageService.savePendingBiometricPassword(password);
            if (!context.mounted) return;
            context.go(AppRoutes.roleLoader);
          } else {
            context.go(AppRoutes.roleLoader);
          }
        }
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
        if (state is LoginEmailNotVerified) {
          _showEmailVerificationDialog(context, state.message);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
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
                        onPressed: () => context.canPop()
                            ? context.pop()
                            : context.go(AppRoutes.authEntry),
                      ),
                    ),
                  ),
                  const AnimatedEntrance(
                    delay: Duration(milliseconds: 50),
                    child: AuthLogoHeader(size: 130),
                  ),
                  const SizedBox(height: 32),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 100),
                    child: Column(
                      children: [
                        Center(
                          child: Text(
                            l.login_welcome_back,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            l.login_subtitle,
                            style: const TextStyle(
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
                    delay: const Duration(milliseconds: 200),
                    child: AuthTextField(
                      label: l.email_hint,
                      hint: l.login_email_hint,
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? l.common_required : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 270),
                    child: AuthTextField(
                      label: l.password_hint,
                      hint: l.login_password_placeholder,
                      controller: _passCtrl,
                      isPassword: true,
                      validator: (v) =>
                          (v == null || v.isEmpty) ? l.common_required : null,
                    ),
                  ),
                  const SizedBox(height: 8),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 320),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton(
                        onPressed: () =>
                            context.push(AppRoutes.forgotPassword),
                        child: Text(
                          l.forgot_password,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 13,
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 360),
                    child: BlocBuilder<LoginCubit, LoginState>(
                      builder: (context, state) {
                        return Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: state is LoginLoading
                                    ? null
                                    : () {
                                        if (_formKey.currentState!.validate()) {
                                          context.read<LoginCubit>().login(
                                                email: _emailCtrl.text.trim(),
                                                password: _passCtrl.text,
                                              );
                                        }
                                      },
                                child: state is LoginLoading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          color: AppColors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Text(
                                        l.sign_in,
                                        style: const TextStyle(
                                          fontFamily: AppConstants.fontFamily,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
                            if (_biometricIcon != null) ...[
                              const SizedBox(width: 10),
                              OutlinedButton(
                                onPressed: _loginWithBiometric,
                                style: OutlinedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: const Size(54, 54),
                                  maximumSize: const Size(54, 54),
                                ),
                                child: Icon(_biometricIcon, size: 26),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 400),
                    child: Row(
                      children: [
                        const Expanded(child: Divider(color: AppColors.strokeColor)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            l.common_or,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 14,
                              color: AppColors.descriptionColor,
                            ),
                          ),
                        ),
                        const Expanded(child: Divider(color: AppColors.strokeColor)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  AnimatedEntrance(
                    delay: const Duration(milliseconds: 440),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => context.push(AppRoutes.phoneLogin),
                        child: Text(
                          l.login_with_phone,
                          style: const TextStyle(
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
          ),
        ),
      ),
    );
  }
}

