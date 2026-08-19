import 'package:app/core/helpers/cache_helper.dart';
import 'package:app/core/services/secure_storage_service.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _datasource;
  AuthRepositoryImpl(this._datasource);

  UserEntity _toEntity(UserModel model) => UserEntity(
        id: model.id,
        email: model.email,
        name: model.name,
        image: model.image,
        phoneNumber: model.phoneNumber,
        role: model.effectiveRole,
      );

  Future<UserEntity> _processAuthResponse(Map<String, dynamic> response) async {
    final token = response['token'] as String?;
    final userJson = response['user'] as Map<String, dynamic>?;

    if (token == null || userJson == null) {
      throw Exception('استجابة غير صالحة من الخادم');
    }

    final userModel = UserModel.fromJson(userJson);
    await SecureStorageService.saveToken(token);
    await SecureStorageService.saveRole(userModel.effectiveRole);
    await CacheHelper.saveUserData(userModel.toJson());
    return _toEntity(userModel);
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    final response = await _datasource.login(email: email, password: password);
    final entity = await _processAuthResponse(response);
    await SecureStorageService.saveWebCredentials(email, password);
    return entity;
  }

  @override
  Future<String> signup({
    required String name,
    required String password,
    required String confirmPassword,
    required String accountType,
    required String loginMethod,
    String? email,
    String? phoneNumber,
  }) async {
    final response = await _datasource.signup(
      name: name,
      password: password,
      confirmPassword: confirmPassword,
      accountType: accountType,
      loginMethod: loginMethod,
      email: email,
      phoneNumber: phoneNumber,
    );
    final message = response['message'] as String? ?? 'تم إنشاء الحساب بنجاح';
    return message;
  }

  @override
  Future<void> sendPhoneOtp({required String phoneNumber}) =>
      _datasource.sendPhoneOtp(phoneNumber: phoneNumber);

  @override
  Future<UserEntity> verifyPhoneOtp({
    required String phoneNumber,
    required String code,
  }) async {
    final response = await _datasource.verifyPhoneOtp(
      phoneNumber: phoneNumber,
      code: code,
    );
    return _processAuthResponse(response);
  }

  @override
  Future<void> forgotPassword({
    String? email,
    String? phoneNumber,
    String loginMethod = 'EMAIL',
  }) =>
      _datasource.forgotPassword(
        email: email,
        phoneNumber: phoneNumber,
        loginMethod: loginMethod,
      );

  @override
  Future<void> resetPassword({
    String? token,
    String? code,
    String? phoneNumber,
    required String newPassword,
  }) =>
      _datasource.resetPassword(
        token: token,
        code: code,
        phoneNumber: phoneNumber,
        newPassword: newPassword,
      );

  @override
  Future<UserEntity> getMe() async {
    final model = await _datasource.getMe();
    await SecureStorageService.saveRole(model.effectiveRole);
    await CacheHelper.saveUserData(model.toJson());
    return _toEntity(model);
  }

  @override
  Future<void> logout() async {
    await _datasource.logout();
    await SecureStorageService.clearAll();
    await CacheHelper.clearUserData();
  }
}
