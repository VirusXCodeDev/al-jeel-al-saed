import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login({required String email, required String password});
  Future<UserEntity> signup({
    required String email,
    required String name,
    required String password,
    required String accountType,
  });
  Future<void> forgotPassword({required String email});
  Future<void> resetPassword({required String token, required String newPassword});
  Future<UserEntity> getMe();
  Future<void> logout();
}
