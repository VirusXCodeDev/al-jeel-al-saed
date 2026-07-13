import 'package:app/core/api/api_error.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/auth/domain/repositories/auth_repository.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final AuthRepository _repository;
  ForgotPasswordCubit(this._repository) : super(ForgotPasswordInitial());

  Future<void> sendResetLink({required String email}) async {
    emit(ForgotPasswordLoading());
    try {
      await _repository.forgotPassword(email: email);
      emit(ForgotPasswordSuccess());
    } on ApiError catch (e) {
      emit(ForgotPasswordFailure(e.message));
    } catch (e) {
      emit(ForgotPasswordFailure(ApiError.messageFrom(e)));
    }
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    emit(ForgotPasswordLoading());
    try {
      await _repository.resetPassword(token: token, newPassword: newPassword);
      emit(ForgotPasswordSuccess());
    } on ApiError catch (e) {
      emit(ForgotPasswordFailure(e.message));
    } catch (e) {
      emit(ForgotPasswordFailure(ApiError.messageFrom(e)));
    }
  }
}
