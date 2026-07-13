import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth/error_codes.dart' as auth_error;
import 'package:app/core/helpers/cache_helper.dart';

class BiometricService {
  static final _auth = LocalAuthentication();

  static Future<bool> isAvailable() async {
    try {
      final canCheck = await _auth.canCheckBiometrics;
      final isSupported = await _auth.isDeviceSupported();
      return canCheck && isSupported;
    } catch (_) {
      return false;
    }
  }

  static bool isEnabled() => CacheHelper.isBiometricEnabled();

  static Future<void> setEnabled(bool value) =>
      CacheHelper.setBiometricEnabled(value);

  static bool wasAsked() => CacheHelper.wasBiometricAsked();

  static Future<void> markAsked() => CacheHelper.setBiometricAsked(true);

  /// Returns true if biometric passed, false if user cancelled/failed.
  /// [onError] is called with a human-readable Arabic message on hard failures
  /// (permission denied, no enrolled biometrics, locked out).
  static Future<bool> authenticate({
    String reason = 'تأكيد هويتك للدخول إلى التطبيق',
    void Function(String message)? onError,
  }) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } on PlatformException catch (e) {
      final msg = switch (e.code) {
        auth_error.notAvailable      => 'البصمة غير متاحة على هذا الجهاز',
        auth_error.notEnrolled       => 'لم يتم تسجيل أي بصمة على الجهاز',
        auth_error.lockedOut         => 'البصمة مقفلة مؤقتاً، حاول لاحقاً',
        auth_error.permanentlyLockedOut => 'البصمة مقفلة نهائياً، يرجى إلغاء قفل الجهاز أولاً',
        auth_error.passcodeNotSet    => 'يرجى تفعيل قفل الشاشة على الجهاز أولاً',
        _                            => null,
      };
      if (msg != null) onError?.call(msg);
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Returns the icon for the quick-login button, or null if biometric
  /// is not enabled or unavailable.
  static Future<IconData?> biometricButtonIcon() async {
    if (!isEnabled()) return null;
    try {
      final types = await _auth.getAvailableBiometrics();
      if (types.contains(BiometricType.face)) return Icons.face_rounded;
      if (types.contains(BiometricType.fingerprint)) return Icons.fingerprint_rounded;
      if (types.isNotEmpty) return Icons.fingerprint_rounded;
      return null;
    } catch (_) {
      return null;
    }
  }
}
