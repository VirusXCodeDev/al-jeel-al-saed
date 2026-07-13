import 'package:app/core/api/api_error.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/auth/domain/repositories/auth_repository.dart';
import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final AuthRepository _repository;
  SignupCubit(this._repository) : super(SignupInitial());

  Future<void> signup({
    required String name,
    required String password,
    required String confirmPassword,
    required String accountType,
    required String loginMethod,
    String? email,
    String? phoneNumber,
  }) async {
    emit(SignupLoading());
    try {
      final message = await _repository.signup(
        name: name,
        password: password,
        confirmPassword: confirmPassword,
        accountType: accountType,
        loginMethod: loginMethod,
        email: email,
        phoneNumber: phoneNumber,
      );
      emit(SignupSuccess(message));
    } on ApiError catch (e) {
      emit(SignupFailure(e.message));
    } catch (e) {
      emit(SignupFailure(ApiError.messageFrom(e)));
    }
  }
}
