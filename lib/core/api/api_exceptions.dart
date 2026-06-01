import 'package:dio/dio.dart';
import 'api_error.dart';

class ApiException {
  static ApiError handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiError(message: 'انتهت مهلة الاتصال، حاول مجدداً');

      case DioExceptionType.sendTimeout:
        return const ApiError(message: 'انتهت مهلة إرسال الطلب، حاول مجدداً');

      case DioExceptionType.receiveTimeout:
        return const ApiError(message: 'انتهت مهلة استقبال البيانات، حاول مجدداً');

      case DioExceptionType.badCertificate:
        return const ApiError(message: 'خطأ في شهادة الأمان SSL');

      case DioExceptionType.badResponse:
        return _handleBadResponse(error);

      case DioExceptionType.cancel:
        return const ApiError(message: 'تم إلغاء الطلب');

      case DioExceptionType.connectionError:
        return const ApiError(message: 'لا يوجد اتصال بالإنترنت');

      case DioExceptionType.unknown:
        final msg = error.error?.toString() ?? '';
        if (msg.contains('Filter error')) {
          return const ApiError(message: 'الشبكة محجوبة، جرب استخدام VPN');
        }
        if (msg.contains('handshake') || msg.contains('certificate')) {
          return const ApiError(message: 'خطأ في مصافحة SSL');
        }
        return const ApiError(message: 'حدث خطأ غير متوقع، حاول مجدداً');
    }
  }

  static ApiError _handleBadResponse(DioException error) {
    final response = error.response;
    final statusCode = response?.statusCode;
    final data = response?.data;

    // Always try to read the server message first
    final serverMessage = _extractMessage(data);
    final validationErrors = _extractErrors(data);

    if (serverMessage != null && serverMessage.isNotEmpty) {
      return ApiError(
        message: serverMessage,
        statusCode: statusCode,
        errors: validationErrors,
      );
    }

    // Fallback messages when server sends no readable message
    return ApiError(
      message: _fallbackMessage(statusCode),
      statusCode: statusCode,
      errors: validationErrors,
    );
  }

  /// Tries the most common server message field names in order.
  static String? _extractMessage(dynamic data) {
    if (data is! Map<String, dynamic>) return null;
    return (data['message'] ?? data['error'] ?? data['msg'] ?? data['detail'])
        ?.toString();
  }

  /// Extracts field-level validation errors if present.
  static Map<String, dynamic>? _extractErrors(dynamic data) {
    if (data is! Map<String, dynamic>) return null;
    final errors = data['errors'];
    if (errors is Map<String, dynamic>) return errors;
    return null;
  }

  static String _fallbackMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'طلب غير صحيح';
      case 401:
        return 'غير مصرح، يرجى تسجيل الدخول مجدداً';
      case 403:
        return 'ليس لديك صلاحية للوصول';
      case 404:
        return 'المورد المطلوب غير موجود';
      case 408:
        return 'انتهت مهلة الطلب';
      case 422:
        return 'البيانات المُرسلة غير صحيحة';
      case 429:
        return 'طلبات كثيرة، يرجى الانتظار قليلاً';
      case 500:
        return 'خطأ داخلي في الخادم';
      case 502:
        return 'الخادم غير متاح مؤقتاً';
      case 503:
        return 'الخدمة غير متاحة حالياً';
      default:
        return 'حدث خطأ، حاول مجدداً';
    }
  }
}
