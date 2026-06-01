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
      {'email': email, 'password': password},
    );
    return response as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> signup({
    required String email,
    required String name,
    required String password,
    required String accountType,
  }) async {
    final response = await _apiService.post(
      AuthEndpoints.signup,
      {
        'email': email,
        'name': name,
        'password': password,
        'accountType': accountType,
      },
    );
    return response as Map<String, dynamic>;
  }

  Future<void> forgotPassword({required String email}) async {
    await _apiService.post(AuthEndpoints.forgotPassword, {'email': email});
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    await _apiService.post(
      AuthEndpoints.resetPassword,
      {'token': token, 'newPassword': newPassword},
    );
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
