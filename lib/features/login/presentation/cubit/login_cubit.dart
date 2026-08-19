import 'package:app/core/api/api_error.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/auth/domain/repositories/auth_repository.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _repository;
  LoginCubit(this._repository) : super(LoginInitial());

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());
    try {
      await _repository.login(email: email, password: password);
      emit(LoginSuccess());
    } on ApiError catch (e) {
      if (e.statusCode == 403) {
        emit(LoginEmailNotVerified(e.message));
      } else {
        emit(LoginFailure(e.message));
      }
    } catch (e) {
      emit(LoginFailure(ApiError.messageFrom(e)));
    }
  }
}
