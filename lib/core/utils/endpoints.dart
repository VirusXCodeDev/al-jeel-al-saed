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
  static String access(String id) => '/api/courses/$id/access';
}

class ChatEndpoints {
  static const String rooms = '/api/chats/rooms';
  static const String globalRooms = '/api/chats/global-rooms';
  static String messages(String roomId) => '/api/chats/rooms/$roomId/messages';
  static String muteRoom(String roomId) => '/api/chats/rooms/$roomId/mute';
  static String editMessage(String messageId) =>
      '/api/chats/messages/$messageId';
  static String deleteMessage(String messageId) =>
      '/api/chats/messages/$messageId';
  static const String wsPath = '/api/chats/ws';
}

class UploadEndpoints {
  static const String proxy = '/api/uploads/proxy';
}

class StudentsEndpoints {
  static const String myCourses = '/api/students/me/courses';
}

class PaymentEndpoints {
  static const String checkout = '/api/payments/checkout';
  static const String result   = '/api/payments/result';
  static const String history  = '/api/payments';
}

class AttentionEndpoints {
  static const String summary = '/api/attention/summary';
}

class RatingsEndpoints {
  static String list(String courseId)         => '/api/ratings/$courseId';
  static String upsert(String courseId)       => '/api/ratings/$courseId';
  static String delete(String courseId)       => '/api/ratings/$courseId';
  static String distribution(String courseId) => '/api/ratings/$courseId/distribution';
  static String me(String courseId)           => '/api/ratings/$courseId/me';
}

class BusTrackingEndpoints {
  static const String _base = '/api/buses/tracking';
  // student
  static const String myTracking = '$_base/context/student/my-tracking';
  static const String ws = '$_base/ws';
  static String latestLocation(String tripId) => '$_base/$tripId/latest-location';
  static String tripDetails(String tripId)    => '$_base/$tripId';
  static String replay(String tripId)         => '$_base/replay/$tripId';
  // driver
  static const String myBus     = '$_base/context/driver/my-bus';
  static const String startTrip = '$_base/start';
  static String tripLocation(String tripId)  => '$_base/$tripId/location';
  static String tripStatus(String tripId)    => '$_base/$tripId/status';
  static String tripStudents(String tripId)  => '$_base/$tripId/students';
  static String studentPickup(String tripId, String studentId) =>
      '$_base/$tripId/students/$studentId/pickup';
  static String activeTrip(String busId)     => '$_base/active/$busId';
}

class RadarEndpoints {
  static const String nearby = '/api/radar/nearby';
  static const String submit = '/api/radar';
}

class CategoriesEndpoints {
  static const String list = '/api/categories';
  static String details(String id) => '/api/categories/$id';
}

class QuizEndpoints {
  static String meta(String quizId) => '/api/quizzes/$quizId';
  static const String questions = '/api/questions';
  static String submit(String quizId) => '/api/quizzes/$quizId/submit';
}

class AuthEndpoints {
  static const String webviewTicket = '/api/auth/custom/webview-ticket';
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
