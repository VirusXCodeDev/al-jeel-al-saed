import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/user_model.dart';

class AuthRemoteDatasource {
  final ApiService _apiService;
  AuthRemoteDatasource(this._apiService);

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiService.post(
      AuthEndpoints.login,
      {
        'loginMethod': 'EMAIL',
        'email': email,
        'password': password,
      },
    );
    return response as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> signup({
    required String name,
    required String password,
    required String confirmPassword,
    required String accountType,
    required String loginMethod,
    String? email,
    String? phoneNumber,
  }) async {
    final body = <String, dynamic>{
      'loginMethod': loginMethod,
      'name': name,
      'password': password,
      'confirmPassword': confirmPassword,
      'accountType': accountType,
    };
    if (email != null && email.isNotEmpty) body['email'] = email;
    if (phoneNumber != null && phoneNumber.isNotEmpty) body['phoneNumber'] = phoneNumber;

    final response = await _apiService.post(AuthEndpoints.signup, body);
    return response as Map<String, dynamic>;
  }

  Future<void> sendPhoneOtp({required String phoneNumber}) async {
    await _apiService.post(
      AuthEndpoints.sendPhoneOtp,
      {'phoneNumber': phoneNumber},
    );
  }

  Future<Map<String, dynamic>> verifyPhoneOtp({
    required String phoneNumber,
    required String code,
  }) async {
    final response = await _apiService.post(
      AuthEndpoints.verifyPhoneOtp,
      {'phoneNumber': phoneNumber, 'code': code},
    );
    return response as Map<String, dynamic>;
  }

  Future<void> forgotPassword({
    String? email,
    String? phoneNumber,
    String loginMethod = 'EMAIL',
  }) async {
    final body = <String, dynamic>{'loginMethod': loginMethod};
    if (email != null && email.isNotEmpty) body['email'] = email;
    if (phoneNumber != null && phoneNumber.isNotEmpty) body['phoneNumber'] = phoneNumber;
    await _apiService.post(AuthEndpoints.forgotPassword, body);
  }

  Future<void> resetPassword({
    String? token,
    String? code,
    String? phoneNumber,
    required String newPassword,
  }) async {
    final body = <String, dynamic>{'newPassword': newPassword};
    if (token != null && token.isNotEmpty) body['token'] = token;
    if (code != null && code.isNotEmpty) body['code'] = code;
    if (phoneNumber != null && phoneNumber.isNotEmpty) body['phoneNumber'] = phoneNumber;
    await _apiService.post(AuthEndpoints.resetPassword, body);
  }

  Future<UserModel> getMe() async {
    final response =
        await _apiService.get(AuthEndpoints.me) as Map<String, dynamic>;
    return UserModel.fromJson(response['data'] as Map<String, dynamic>);
  }

  Future<void> logout() async {
    await _apiService.post(AuthEndpoints.logout, {});
  }
}
