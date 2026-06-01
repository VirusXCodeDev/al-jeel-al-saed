import 'package:app/core/api/api_error.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/auth/domain/repositories/auth_repository.dart';
import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final AuthRepository _repository;
  SignupCubit(this._repository) : super(SignupInitial());

  Future<void> signup({
    required String email,
    required String name,
    required String password,
    required String accountType,
  }) async {
    emit(SignupLoading());
    try {
      await _repository.signup(
        email: email,
        name: name,
        password: password,
        accountType: accountType,
      );
      emit(SignupSuccess());
    } on ApiError catch (e) {
      emit(SignupFailure(e.message));
    } catch (_) {
      emit(SignupFailure('حدث خطأ، حاول مجدداً'));
    }
  }
}
