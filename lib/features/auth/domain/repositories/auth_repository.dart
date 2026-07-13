import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login({required String email, required String password});

  Future<String> signup({
    required String name,
    required String password,
    required String confirmPassword,
    required String accountType,
    required String loginMethod,
    String? email,
    String? phoneNumber,
  });

  Future<void> sendPhoneOtp({required String phoneNumber});

  Future<UserEntity> verifyPhoneOtp({
    required String phoneNumber,
    required String code,
  });

  Future<void> forgotPassword({
    String? email,
    String? phoneNumber,
    String loginMethod = 'EMAIL',
  });

  Future<void> resetPassword({
    String? token,
    String? code,
    String? phoneNumber,
    required String newPassword,
  });

  Future<UserEntity> getMe();

  Future<void> logout();
}
