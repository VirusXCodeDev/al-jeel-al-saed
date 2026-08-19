import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/account_type/presentation/pages/account_type_screen.dart';
import '../../features/auth_entry/presentation/pages/auth_entry_screen.dart';
import '../../features/auth_method/presentation/pages/auth_method_screen.dart';
import '../../features/forgot_password/presentation/pages/forgot_password_screen.dart';
import '../../features/forgot_password/presentation/pages/reset_password_screen.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/subjects/presentation/pages/subjects_screen.dart';
import '../../features/account/presentation/pages/edit_profile_screen.dart';
import '../../features/account/presentation/pages/account_settings_screen.dart';
import '../../features/account/presentation/pages/change_password_screen.dart';
import '../../features/account/presentation/pages/biometric_login_screen.dart';
import '../../features/account/presentation/pages/delete_account_screen.dart';
import '../../features/courses/presentation/pages/course_details_screen.dart';
import '../../features/courses/presentation/pages/courses_screen.dart';
import '../../features/notifications/presentation/pages/notifications_screen.dart';
import '../../features/support/presentation/pages/support_screen.dart';
import '../../features/support/presentation/pages/faq_screen.dart';
import '../../features/support/presentation/pages/faq_answer_screen.dart';
import '../../features/chat/presentation/pages/chat_rooms_page.dart';
import '../../features/chat/presentation/pages/active_chat_page.dart';
import '../../features/chat/data/models/chat_room_model.dart';
import '../../features/lessons/presentation/pages/lesson_player_screen.dart';
import '../../features/payment/presentation/pages/payment_screen.dart';
import '../../features/bus_tracking/presentation/pages/bus_trip_screen.dart';
import '../../features/courses/presentation/pages/category_courses_screen.dart';
import '../../features/login/presentation/pages/login_screen.dart';
import '../../features/role_loader/presentation/pages/role_loader_screen.dart';
import '../../features/account/presentation/pages/language_screen.dart';
import '../../features/account/presentation/pages/privacy_screen.dart';
import '../../features/account/presentation/pages/terms_screen.dart';
import '../../features/onboarding/presentation/pages/onboarding_screen.dart';
import '../../features/permissions/presentation/pages/permissions_screen.dart';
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
      path: AppRoutes.permissions,
      builder: (context, state) => const PermissionsScreen(),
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
      pageBuilder: (context, state) {
        final accountType = (state.extra as String?) ?? 'STUDENT';
        return slideRightPage(state, SignupScreen(accountType: accountType));
      },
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
    GoRoute(
      path: AppRoutes.subjects,
      pageBuilder: (context, state) =>
          slideRightPage(state, const SubjectsScreen()),
    ),
    GoRoute(
      path: AppRoutes.editProfile,
      pageBuilder: (context, state) =>
          slideRightPage(state, const EditProfileScreen()),
    ),
    GoRoute(
      path: AppRoutes.accountSettings,
      pageBuilder: (context, state) =>
          slideRightPage(state, const AccountSettingsScreen()),
    ),
    GoRoute(
      path: AppRoutes.changePassword,
      pageBuilder: (context, state) =>
          slideRightPage(state, const ChangePasswordScreen()),
    ),
    GoRoute(
      path: AppRoutes.biometricLogin,
      pageBuilder: (context, state) =>
          slideRightPage(state, const BiometricLoginScreen()),
    ),
    GoRoute(
      path: AppRoutes.deleteAccount,
      pageBuilder: (context, state) =>
          slideRightPage(state, const DeleteAccountScreen()),
    ),
    GoRoute(
      path: AppRoutes.courses,
      pageBuilder: (context, state) =>
          slideRightPage(state, const CoursesScreen()),
    ),
    GoRoute(
      path: AppRoutes.courseDetails,
      pageBuilder: (context, state) => slideRightPage(
        state,
        CourseDetailsScreen(courseId: state.extra as String? ?? ''),
      ),
    ),
    GoRoute(
      path: AppRoutes.notifications,
      pageBuilder: (context, state) =>
          slideRightPage(state, const NotificationsScreen()),
    ),
    GoRoute(
      path: AppRoutes.support,
      pageBuilder: (context, state) =>
          slideRightPage(state, const SupportScreen()),
    ),
    GoRoute(
      path: AppRoutes.faqs,
      pageBuilder: (context, state) =>
          slideRightPage(state, const FaqScreen()),
    ),
    GoRoute(
      path: AppRoutes.faqAnswer,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, String>? ?? {};
        return slideRightPage(
          state,
          FaqAnswerScreen(
            question: extra['question'] ?? '',
            answer: extra['answer'] ?? '',
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.chatRooms,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return slideRightPage(
          state,
          ChatRoomsPage(
            courseId: extra['courseId'] as String? ?? '',
            courseTitle: extra['courseTitle'] as String? ?? '',
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.activeChat,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return slideRightPage(
          state,
          ActiveChatPage(
            roomId: extra['roomId'] as String? ?? '',
            room: extra['room'] as ChatRoomModel,
            courseTitle: extra['courseTitle'] as String? ?? '',
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.lessonPlayer,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return slideRightPage(
          state,
          LessonPlayerScreen(
            lessonIds: List<String>.from(extra['lessonIds'] as List? ?? []),
            initialIndex: extra['lessonIndex'] as int? ?? 0,
            chapterTitle: extra['chapterTitle'] as String? ?? '',
            courseTitle: extra['courseTitle'] as String? ?? '',
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.payment,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return slideRightPage(
          state,
          PaymentScreen(
            courseId: extra['courseId'] as String? ?? '',
            courseTitle: extra['courseTitle'] as String? ?? '',
            amount: extra['amount'] as int? ?? 0,
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.busTrip,
      pageBuilder: (context, state) =>
          slideRightPage(state, const BusTripScreen()),
    ),
    GoRoute(
      path: AppRoutes.roleLoader,
      builder: (context, state) => const RoleLoaderScreen(),
    ),
    GoRoute(
      path: AppRoutes.language,
      pageBuilder: (context, state) =>
          slideRightPage(state, const LanguageScreen()),
    ),
    GoRoute(
      path: AppRoutes.privacy,
      pageBuilder: (context, state) =>
          slideRightPage(state, const PrivacyScreen()),
    ),
    GoRoute(
      path: AppRoutes.terms,
      pageBuilder: (context, state) =>
          slideRightPage(state, const TermsScreen()),
    ),
    GoRoute(
      path: AppRoutes.categoryCourses,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return slideRightPage(
          state,
          CategoryCoursesScreen(
            categoryId: extra['categoryId'] as String? ?? '',
            categoryName: extra['categoryName'] as String? ?? '',
          ),
        );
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
