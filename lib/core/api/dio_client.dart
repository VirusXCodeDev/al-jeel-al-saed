import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../helpers/cache_helper.dart';
import '../routes/app_pages.dart';
import '../routes/app_routes.dart';
import '../services/secure_storage_service.dart';
import '../utils/app_env.dart';

class DioClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppEnvironment.baseUrl,
      headers: {
        'Accept': 'application/json',
      },
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      validateStatus: (status) {
        return status != 401;
      },
    ),
  );

  DioClient() {
    // Add logging interceptor for debug mode ONLY
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          request: true,
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          responseBody: true,
          error: true,
          logPrint: (object) {
            debugPrint(object.toString());
          },
        ),
      );
    }

    // Add auth interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Print request details in debug mode ONLY
          if (kDebugMode) {
            _printRequestDetails(options);
          }

          if (options.data is! FormData) {
            options.headers['Content-Type'] = 'application/json';
          } else {
            // Explicitly set content-type with the correct boundary so the
            // server can parse the multipart body.
            final boundary = (options.data as FormData).boundary;
            options.headers['content-type'] =
                'multipart/form-data; boundary=$boundary';
          }

          // Add authorization header if token exists
          final String? token = await SecureStorageService.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          // Add Accept-Language header
          final prefs = await SharedPreferences.getInstance();
          final lang = prefs.getString('language_code') ?? 'ar';
          options.headers['Accept-Language'] = lang;
          options.headers['lang'] = lang; // Some APIs use 'lang'
          if (kDebugMode) {
            debugPrint('--------------------------------------------------');
            debugPrint('Current Language sent in Header: $lang');
            debugPrint('--------------------------------------------------');
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          // Print response details in debug mode ONLY
          if (kDebugMode) {
            _printResponseDetails(response);
          }
          return handler.next(response);
        },
        onError: (DioException error, handler) async {
          // Print error details in debug mode ONLY
          if (kDebugMode) {
            _printErrorDetails(error);
          }

          if (error.response?.statusCode == 401) {
            final path = error.requestOptions.path;
            final isAuthRoute = path.contains('/api/auth/');
            if (!isAuthRoute) {
              await SecureStorageService.clearSession();
              await CacheHelper.clearUserData();
              router.go(AppRoutes.authEntry);
            }
          }

          return handler.next(error);
        },
      ),
    );
  }

  void _printRequestDetails(RequestOptions options) {
    debugPrint(
      '╔════════════════════════════════════════════════════════════════════════════════╗',
    );
    debugPrint(
      '║                                🌐 API REQUEST                                  ║',
    );
    debugPrint(
      '╠════════════════════════════════════════════════════════════════════════════════╣',
    );
    debugPrint('║ METHOD: ${options.method}');
    debugPrint('║ URL: ${options.uri}');
    debugPrint('║ HEADERS:');
    options.headers.forEach((key, value) {
      if (key != 'Authorization') {
        debugPrint('║   $key: $value');
      } else {
        debugPrint('║   $key: ******');
      }
    });

    if (options.data != null) {
      debugPrint('║ BODY:');
      try {
        final prettyJson = _formatJson(options.data);
        prettyJson.split('\n').forEach((line) {
          debugPrint('║   $line');
        });
      } catch (e) {
        debugPrint('║   ${options.data}');
      }
    }
    debugPrint(
      '╚════════════════════════════════════════════════════════════════════════════════╝',
    );
  }

  void _printResponseDetails(Response response) {
    debugPrint(
      '╔════════════════════════════════════════════════════════════════════════════════╗',
    );
    debugPrint(
      '║                                📥 API RESPONSE                                 ║',
    );
    debugPrint(
      '╠════════════════════════════════════════════════════════════════════════════════╣',
    );
    debugPrint('║ URL: ${response.requestOptions.uri}');
    debugPrint('║ STATUS CODE: ${response.statusCode}');
    debugPrint('║ STATUS MESSAGE: ${response.statusMessage}');
    debugPrint('║ HEADERS:');
    response.headers.forEach((name, values) {
      debugPrint('║   $name: $values');
    });

    if (response.data != null) {
      debugPrint('║ BODY:');
      try {
        final prettyJson = _formatJson(response.data);
        prettyJson.split('\n').forEach((line) {
          debugPrint('║   $line');
        });
      } catch (e) {
        debugPrint('║   ${response.data}');
      }
    }
    debugPrint(
      '╚════════════════════════════════════════════════════════════════════════════════╝',
    );
  }

  void _printErrorDetails(DioException error) {
    debugPrint(
      '╔════════════════════════════════════════════════════════════════════════════════╗',
    );
    debugPrint(
      '║                                ❌ API ERROR                                    ║',
    );
    debugPrint(
      '╠════════════════════════════════════════════════════════════════════════════════╣',
    );
    debugPrint('║ URL: ${error.requestOptions.uri}');
    debugPrint('║ ERROR TYPE: ${error.type}');
    debugPrint('║ MESSAGE: ${error.message}');

    if (error.response != null) {
      debugPrint('║ STATUS CODE: ${error.response!.statusCode}');
      debugPrint('║ RESPONSE DATA:');
      try {
        final prettyJson = _formatJson(error.response!.data);
        prettyJson.split('\n').forEach((line) {
          debugPrint('║   $line');
        });
      } catch (e) {
        debugPrint('║   ${error.response!.data}');
      }
    }

    if (kDebugMode) {
      debugPrint('║ STACK TRACE: ${error.stackTrace}');
    }

    debugPrint(
      '╚════════════════════════════════════════════════════════════════════════════════╝',
    );
  }

  String _formatJson(dynamic data) {
    const JsonEncoder encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(data);
  }

  Dio get dio => _dio;
}
