import 'package:flutter/material.dart';
import '../localizations/generated/l10n.dart';
import '../services/biometric_service.dart';
import '../theme/app_colors.dart';
import '../utils/app_constants.dart';

/// Shows a dialog telling the user that no biometrics are enrolled on their
/// device and offering to open the phone's security settings.
Future<void> showBiometricNotEnrolledDialog(BuildContext context) {
  final l = S.of(context);
  return showDialog<void>(
    context: context,
    builder: (ctx) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon badge
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.fingerprint_rounded,
                color: AppColors.primary,
                size: 36,
              ),
            ),
            const SizedBox(height: 18),
            // Title
            Text(
              l.biometric_not_enrolled_title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.textColor,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            // Body
            Text(
              l.biometric_not_enrolled_body,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 13,
                color: AppColors.descriptionColor,
                height: 1.65,
              ),
            ),
            const SizedBox(height: 24),
            // Open settings button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  await BiometricService.openDeviceSettings();
                },
                icon: const Icon(Icons.settings_rounded, size: 18),
                label: Text(
                  l.biometric_open_phone_settings,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            // Cancel button
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(
                  l.common_cancel,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.descriptionColor,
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
