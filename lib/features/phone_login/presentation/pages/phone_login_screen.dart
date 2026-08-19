import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/database/accounts_database.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/services/biometric_service.dart';
import 'package:app/core/services/secure_storage_service.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/account_picker_sheet.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import 'package:app/core/widgets/auth_logo_header.dart';
import 'package:app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:app/features/auth/data/repositories/auth_repository_impl.dart';
import '../cubit/phone_login_cubit.dart';
import '../cubit/phone_login_state.dart';
import 'package:app/core/localizations/generated/l10n.dart';

class PhoneLoginScreen extends StatelessWidget {
  const PhoneLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PhoneLoginCubit(
        AuthRepositoryImpl(AuthRemoteDatasource(ApiService())),
      ),
      child: const _PhoneLoginView(),
    );
  }
}

class _PhoneLoginView extends StatefulWidget {
  const _PhoneLoginView();

  @override
  State<_PhoneLoginView> createState() => _PhoneLoginViewState();
}

class _PhoneLoginViewState extends State<_PhoneLoginView> {
  final _phoneCtrl = TextEditingController();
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

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  String get _fullPhone {
    final raw = _phoneCtrl.text.trim();
    if (raw.startsWith('+')) return raw;
    return '+966$raw';
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return BlocListener<PhoneLoginCubit, PhoneLoginState>(
      listener: (context, state) {
        if (state is PhoneLoginOtpSent) {
          context.push(AppRoutes.otp, extra: _fullPhone);
        }
        if (state is PhoneLoginFailure) {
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
                          l.phone_login_subtitle,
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
                  delay: const Duration(milliseconds: 240),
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
                            child: TextField(
                              controller: _phoneCtrl,
                              keyboardType: TextInputType.phone,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 14,
                                color: AppColors.textColor,
                              ),
                              decoration: InputDecoration(
                                hintText: l.phone_login_hint,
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
                const SizedBox(height: 24),
                AnimatedEntrance(
                  delay: const Duration(milliseconds: 310),
                  child: BlocBuilder<PhoneLoginCubit, PhoneLoginState>(
                    builder: (context, state) {
                      return Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: state is PhoneLoginLoading
                                  ? null
                                  : () {
                                      if (_phoneCtrl.text.trim().isNotEmpty) {
                                        context
                                            .read<PhoneLoginCubit>()
                                            .sendOtp(phoneNumber: _fullPhone);
                                      }
                                    },
                              child: state is PhoneLoginLoading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: AppColors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      l.phone_login_send_code,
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
                  delay: const Duration(milliseconds: 360),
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
                  delay: const Duration(milliseconds: 400),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => context.push(AppRoutes.login),
                      child: Text(
                        l.phone_login_with_email,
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
    );
  }
}
