import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/account_type/presentation/pages/account_type_screen.dart';
import '../../features/auth_entry/presentation/pages/auth_entry_screen.dart';
import '../../features/auth_method/presentation/pages/auth_method_screen.dart';
import '../../features/forgot_password/presentation/pages/forgot_password_screen.dart';
import '../../features/forgot_password/presentation/pages/reset_password_screen.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/login/presentation/pages/login_screen.dart';
import '../../features/onboarding/presentation/pages/onboarding_screen.dart';
import '../../features/otp/presentation/pages/otp_screen.dart';
import '../../features/phone_login/presentation/pages/phone_login_screen.dart';
import '../../features/signup/presentation/pages/signup_screen.dart';
import '../../features/splash/presentation/pages/splash_screen.dart';
import 'app_routes.dart';

final router = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: AppRoutes.authEntry,
      pageBuilder: (context, state) =>
          slideRightPage(state, const AuthEntryScreen()),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.accountType,
      pageBuilder: (context, state) =>
          slideRightPage(state, const AccountTypeScreen()),
    ),
    GoRoute(
      path: AppRoutes.authMethod,
      pageBuilder: (context, state) {
        final accountType = (state.extra as String?) ?? 'STUDENT';
        return slideRightPage(
          state,
          AuthMethodScreen(accountType: accountType),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.login,
      pageBuilder: (context, state) =>
          slideRightPage(state, const LoginScreen()),
    ),
    GoRoute(
      path: AppRoutes.phoneLogin,
      pageBuilder: (context, state) =>
          slideRightPage(state, const PhoneLoginScreen()),
    ),
    GoRoute(
      path: AppRoutes.otp,
      pageBuilder: (context, state) {
        final phoneNumber = (state.extra as String?) ?? '';
        return slideRightPage(state, OtpScreen(phoneNumber: phoneNumber));
      },
    ),
    GoRoute(
      path: AppRoutes.signup,
      pageBuilder: (context, state) =>
          slideRightPage(state, const SignupScreen()),
    ),
    GoRoute(
      path: AppRoutes.forgotPassword,
      pageBuilder: (context, state) =>
          slideRightPage(state, const ForgotPasswordScreen()),
    ),
    GoRoute(
      path: AppRoutes.resetPassword,
      pageBuilder: (context, state) {
        final token = (state.extra as String?) ?? '';
        return slideRightPage(state, ResetPasswordScreen(token: token));
      },
    ),
  ],
);

CustomTransitionPage slideUpPage(GoRouterState state, Widget child) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 400),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slide = Tween<Offset>(
        begin: const Offset(0, 1),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
      );
      return SlideTransition(position: slide, child: child);
    },
  );
}

CustomTransitionPage slideRightPage(GoRouterState state, Widget child) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 400),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slide = Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
      );
      final fade = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: animation,
          curve: const Interval(0, 0.5),
        ),
      );
      return FadeTransition(
        opacity: fade,
        child: SlideTransition(position: slide, child: child),
      );
    },
  );
}
