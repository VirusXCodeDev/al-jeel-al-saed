import 'package:app/core/api/api_error.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/auth/domain/repositories/auth_repository.dart';
import 'phone_login_state.dart';

class PhoneLoginCubit extends Cubit<PhoneLoginState> {
  final AuthRepository _repository;
  PhoneLoginCubit(this._repository) : super(PhoneLoginInitial());

  Future<void> sendOtp({required String phoneNumber}) async {
    emit(PhoneLoginLoading());
    try {
      await _repository.sendPhoneOtp(phoneNumber: phoneNumber);
      emit(PhoneLoginOtpSent());
    } on ApiError catch (e) {
      emit(PhoneLoginFailure(e.message));
    } catch (e) {
      emit(PhoneLoginFailure(ApiError.messageFrom(e)));
    }
  }
}
