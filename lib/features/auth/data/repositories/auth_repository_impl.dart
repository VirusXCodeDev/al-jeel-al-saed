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
        role: model.role,
      );

  Future<UserEntity> _processAuthResponse(
    Map<String, dynamic> response,
  ) async {
    final token = response['token'] as String;
    final userModel =
        UserModel.fromJson(response['user'] as Map<String, dynamic>);
    await SecureStorageService.saveToken(token);
    await CacheHelper.saveUserData(userModel.toJson());
    return _toEntity(userModel);
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    final response =
        await _datasource.login(email: email, password: password);
    return _processAuthResponse(response);
  }

  @override
  Future<UserEntity> signup({
    required String email,
    required String name,
    required String password,
    required String accountType,
  }) async {
    final response = await _datasource.signup(
      email: email,
      name: name,
      password: password,
      accountType: accountType,
    );
    return _processAuthResponse(response);
  }

  @override
  Future<void> forgotPassword({required String email}) =>
      _datasource.forgotPassword(email: email);

  @override
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) =>
      _datasource.resetPassword(token: token, newPassword: newPassword);

  @override
  Future<UserEntity> getMe() async {
    final model = await _datasource.getMe();
    return _toEntity(model);
  }

  @override
  Future<void> logout() async {
    await _datasource.logout();
    await SecureStorageService.clearAll();
    await CacheHelper.clearUserData();
  }
}
