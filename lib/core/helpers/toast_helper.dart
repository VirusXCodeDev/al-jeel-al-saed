// toast_helper.dart
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import '../utils/text_styles.dart';

class ToastHelper {
  // Success Toast
  static void success({
    required BuildContext context,
    required String title,
    String? description,
    Duration duration = const Duration(seconds: 4),
    AlignmentGeometry alignment = Alignment.bottomCenter,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.fillColored,
      title: Text(
        title,
        style: monsterMedium(
          context,
        ).copyWith(fontSize: 14, color: Colors.white),
      ),
      description: description != null
          ? Text(
              description,
              style: monsterRegular(
                context,
              ).copyWith(fontSize: 12, color: Colors.white.withValues(alpha: 0.9)),
            )
          : null,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ],
      autoCloseDuration: duration,
      dragToClose: true,
      showProgressBar: false,
      closeOnClick: false,
      pauseOnHover: true,
      alignment: alignment,
    );
  }

  // Warning Toast
  static void warning({
    required BuildContext context,
    required String title,
    String? description,
    Duration duration = const Duration(seconds: 5),
    AlignmentGeometry alignment = Alignment.bottomCenter,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.warning,
      style: ToastificationStyle.fillColored,
      title: Text(
        title,
        style: monsterMedium(
          context,
        ).copyWith(fontSize: 14, color: Colors.white),
      ),
      description: description != null
          ? Text(
              description,
              style: monsterRegular(
                context,
              ).copyWith(fontSize: 12, color: Colors.white.withValues(alpha: 0.9)),
            )
          : null,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ],
      autoCloseDuration: duration,
      dragToClose: true,
      showProgressBar: false,
      closeOnClick: false,
      pauseOnHover: true,
      alignment: alignment,
    );
  }

  // Error Toast
  static void error({
    required BuildContext context,
    required String title,
    String? description,
    Duration duration = const Duration(seconds: 6),
    AlignmentGeometry alignment = Alignment.bottomCenter,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.fillColored,
      title: Text(
        title,
        style: monsterMedium(
          context,
        ).copyWith(fontSize: 14, color: Colors.white),
      ),
      description: description != null
          ? Text(
              description,
              style: monsterRegular(
                context,
              ).copyWith(fontSize: 12, color: Colors.white.withValues(alpha: 0.9)),
            )
          : null,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ],
      autoCloseDuration: duration,
      dragToClose: true,
      showProgressBar: false,
      closeOnClick: false,
      pauseOnHover: true,
      alignment: alignment,
    );
  }

  // Info Toast
  static void info({
    required BuildContext context,
    required String title,
    String? description,
    Duration duration = const Duration(seconds: 4),
    AlignmentGeometry alignment = Alignment.bottomCenter,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.info,
      style: ToastificationStyle.fillColored,
      title: Text(
        title,
        style: monsterMedium(
          context,
        ).copyWith(fontSize: 14, color: Colors.white),
      ),
      description: description != null
          ? Text(
              description,
              style: monsterRegular(
                context,
              ).copyWith(fontSize: 12, color: Colors.white.withValues(alpha: 0.9)),
            )
          : null,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ],
      autoCloseDuration: duration,
      dragToClose: true,
      showProgressBar: false,
      closeOnClick: false,
      pauseOnHover: true,
      alignment: alignment,
    );
  }

  // Custom Toast
  static void show({
    required BuildContext context,
    required String title,
    String? description,
    required ToastificationType type,
    required IconData icon,
    required Color color,
    Duration duration = const Duration(seconds: 4),
    AlignmentGeometry alignment = Alignment.bottomCenter,
  }) {
    toastification.show(
      context: context,
      type: type,
      style: ToastificationStyle.fillColored,
      title: Text(
        title,
        style: monsterMedium(
          context,
        ).copyWith(fontSize: 14, color: Colors.white),
      ),
      description: description != null
          ? Text(
              description,
              style: monsterRegular(
                context,
              ).copyWith(fontSize: 12, color: Colors.white.withValues(alpha: 0.9)),
            )
          : null,
      icon: Icon(icon, color: color),
      primaryColor: color,
      backgroundColor: Colors.white,
      foregroundColor: color,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ],
      autoCloseDuration: duration,
      dragToClose: true,
      showProgressBar: false,
      closeOnClick: false,
      pauseOnHover: true,
      alignment: alignment,
    );
  }
}
