import 'dart:io';
import 'package:dio/dio.dart';
import 'api_error.dart';
import 'api_exceptions.dart';
import 'dio_client.dart';

class ApiService {
  final DioClient _dioClient = DioClient();

  Future<dynamic> get(
    String endPoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        endPoint,
        queryParameters: queryParameters,
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<dynamic> post(String endPoint, Map<String, dynamic> body) async {
    try {
      final response = await _dioClient.dio.post(endPoint, data: body);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<dynamic> postFormData(String endPoint, FormData formData) async {
    try {
      final response = await _dioClient.dio.post(endPoint, data: formData);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<dynamic> put(String endPoint, Map<String, dynamic> body) async {
    try {
      final response = await _dioClient.dio.put(endPoint, data: body);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<dynamic> putFormData(String endPoint, FormData formData) async {
    try {
      final response = await _dioClient.dio.put(endPoint, data: formData);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<dynamic> patch(String endPoint, {Map<String, dynamic>? body}) async {
    try {
      final response = await _dioClient.dio.patch(endPoint, data: body ?? {});
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<dynamic> patchFormData(String endPoint, FormData formData) async {
    try {
      final response = await _dioClient.dio.patch(endPoint, data: formData);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<dynamic> delete(String endPoint, {Map<String, dynamic>? body}) async {
    try {
      final response = await _dioClient.dio.delete(endPoint, data: body);
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<dynamic> uploadFile(
    String endPoint,
    File file, {
    Map<String, dynamic>? fields,
    String fileFieldName = 'file',
    ProgressCallback? onSendProgress,
  }) async {
    try {
      final formData = FormData();
      if (fields != null) {
        fields.forEach(
          (key, value) => formData.fields.add(MapEntry(key, value.toString())),
        );
      }
      formData.files.add(
        MapEntry(
          fileFieldName,
          await MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          ),
        ),
      );
      final response = await _dioClient.dio.post(
        endPoint,
        data: formData,
        onSendProgress: onSendProgress,
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  Future<void> downloadFile(
    String url,
    String savePath, {
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      await _dioClient.dio.download(
        url,
        savePath,
        onReceiveProgress: onReceiveProgress,
      );
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    }
  }

  /// Returns [response.data] on 2xx, otherwise throws [ApiError] with the
  /// server message extracted from the response body.
  dynamic _handleResponse(Response response) {
    final status = response.statusCode ?? 0;
    if (status >= 200 && status < 300) {
      return response.data;
    }

    final data = response.data;
    final serverMessage = _extractMessage(data);
    final errors = _extractErrors(data);

    throw ApiError(
      message: serverMessage ?? 'حدث خطأ، حاول مجدداً',
      statusCode: status,
      errors: errors,
    );
  }

  String? _extractMessage(dynamic data) {
    if (data is! Map<String, dynamic>) return null;
    return (data['message'] ?? data['msg'] ?? data['detail'] ?? data['error'])
        ?.toString();
  }

  Map<String, dynamic>? _extractErrors(dynamic data) {
    if (data is! Map<String, dynamic>) return null;
    final errors = data['errors'];
    if (errors is Map<String, dynamic>) return errors;
    return null;
  }
}
