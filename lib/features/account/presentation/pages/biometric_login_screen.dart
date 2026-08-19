import 'package:flutter/material.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/database/accounts_database.dart';
import 'package:app/core/helpers/cache_helper.dart';
import 'package:app/core/services/biometric_service.dart';
import 'package:app/core/widgets/biometric_not_enrolled_dialog.dart';
import 'package:app/core/services/secure_storage_service.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/custom_app_bar.dart';

class BiometricLoginScreen extends StatefulWidget {
  const BiometricLoginScreen({super.key});

  @override
  State<BiometricLoginScreen> createState() => _BiometricLoginScreenState();
}

class _BiometricLoginScreenState extends State<BiometricLoginScreen> {
  bool _enabled = false;
  bool _available = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final available = await BiometricService.isAvailable();
    if (!mounted) return;
    setState(() {
      _available = available;
      _enabled = BiometricService.isEnabled();
      _loading = false;
    });
  }

  Future<void> _onToggle(bool value) async {
    if (value) {
      // Guard: verify biometrics are enrolled on the device first.
      final enrolled = await BiometricService.hasEnrolledBiometrics();
      if (!mounted) return;
      if (!enrolled) {
        await showBiometricNotEnrolledDialog(context);
        return;
      }

      final userData = CacheHelper.getUserData();
      final email = userData?['email'] as String? ?? '';
      if (email.isEmpty) return;

      final password = await _askForPassword();
      if (!mounted || password == null || password.isEmpty) return;

      final authReason = S.of(context).biometric_auth_reason;
      final authenticated = await BiometricService.authenticate(
        reason: authReason,
      );
      if (!mounted) return;
      if (authenticated) {
        await BiometricService.setEnabled(true);
        await BiometricService.markAsked();
        await SecureStorageService.saveBiometricPassword(email, password);
        await AccountsDatabase.saveAccount(SavedAccount(
          email: email,
          name: userData?['name'] as String?,
          avatarUrl: userData?['image'] as String?,
          role: userData?['role'] as String?,
          lastUsedAt: DateTime.now().millisecondsSinceEpoch,
        ));
        if (mounted) setState(() => _enabled = true);
      }
    } else {
      await BiometricService.setEnabled(false);
      final userData = CacheHelper.getUserData();
      final email = userData?['email'] as String?;
      if (email != null) {
        await AccountsDatabase.removeAccount(email);
        await SecureStorageService.deleteBiometricPassword(email);
      }
      if (mounted) setState(() => _enabled = false);
    }
  }

  Future<String?> _askForPassword() {
    final ctrl = TextEditingController();
    bool obscure = true;
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          backgroundColor: AppColors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            S.of(ctx).biometric_password_dialog_title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.textColor,
            ),
          ),
          content: TextField(
            controller: ctrl,
            obscureText: obscure,
            autofocus: true,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              color: AppColors.textColor,
            ),
            decoration: InputDecoration(
              hintText: '••••••••',
              suffixIcon: IconButton(
                icon: Icon(
                  obscure ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                  color: AppColors.descriptionColor,
                  size: 20,
                ),
                onPressed: () => setS(() => obscure = !obscure),
              ),
            ),
          ),
          actionsPadding:
              const EdgeInsets.fromLTRB(16, 0, 16, 16),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: Text(
                      S.of(ctx).common_cancel,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(ctx).pop(ctrl.text),
                    child: Text(
                      S.of(ctx).common_confirm,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: S.of(context).biometric_title),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 48),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6B8AFF), AppColors.primary],
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                ),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(Icons.fingerprint_rounded,
                  color: AppColors.white, size: 64),
            ),
            const SizedBox(height: 32),
            Text(
              S.of(context).biometric_subtitle,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.textColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              S.of(context).biometric_description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 14,
                height: 1.6,
                color: AppColors.descriptionColor,
              ),
            ),
            const SizedBox(height: 48),
            if (_loading)
              const CircularProgressIndicator()
            else if (!_available)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.fillColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded,
                        color: AppColors.descriptionColor, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        S.of(context).biometric_unavailable,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 13,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.fingerprint_rounded,
                        color: AppColors.primary, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        S.of(context).biometric_enable_label,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textColor,
                        ),
                      ),
                    ),
                    Switch(
                      value: _enabled,
                      onChanged: _onToggle,
                      activeThumbColor: AppColors.primary,
                      activeTrackColor:
                          AppColors.primary.withValues(alpha: 0.4),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
