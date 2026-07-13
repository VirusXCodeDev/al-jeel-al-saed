class NotificationsEndpoints {
  static const String list = '/api/notifications';
  static String markRead(String id) => '/api/notifications/$id/read';
  static const String markAllRead = '/api/notifications/read-all';
}

class LessonsEndpoints {
  static const String list = '/api/lessons';
  static String details(String id) => '/api/lessons/$id';
  static String progress(String id) => '/api/lessons/$id/progress';
}

class ChaptersEndpoints {
  static const String list = '/api/chapters';
  static String details(String id) => '/api/chapters/$id';
}

class CoursesEndpoints {
  static const String list = '/api/courses';
  static String details(String id) => '/api/courses/$id';
}

class AuthEndpoints {
  static const String login = '/api/auth/custom/login';
  static const String signup = '/api/auth/custom/signup';
  static const String forgotPassword = '/api/auth/custom/forgot-password';
  static const String resetPassword = '/api/auth/custom/reset-password';
  static const String me = '/api/auth/custom/me';
  static const String logout = '/api/auth/custom/logout';
  static const String verifyEmail = '/api/auth/custom/verify-email';
  static const String sendVerifyEmail = '/api/auth/custom/send-verification-email';
  static const String sendPhoneOtp = '/api/auth/custom/send-phone-otp';
  static const String verifyPhoneOtp = '/api/auth/custom/verify-phone-otp';
}
