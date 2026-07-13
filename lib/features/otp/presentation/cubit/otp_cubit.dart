import 'package:app/core/api/api_error.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/auth/domain/repositories/auth_repository.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final AuthRepository _repository;
  OtpCubit(this._repository) : super(OtpInitial());

  Future<void> verifyOtp({
    required String phoneNumber,
    required String code,
  }) async {
    emit(OtpLoading());
    try {
      await _repository.verifyPhoneOtp(phoneNumber: phoneNumber, code: code);
      emit(OtpVerified());
    } on ApiError catch (e) {
      emit(OtpFailure(e.message));
    } catch (e) {
      emit(OtpFailure(ApiError.messageFrom(e)));
    }
  }

  Future<void> resendOtp({required String phoneNumber}) async {
    emit(OtpLoading());
    try {
      await _repository.sendPhoneOtp(phoneNumber: phoneNumber);
      emit(OtpResent());
    } on ApiError catch (e) {
      emit(OtpFailure(e.message));
    } catch (e) {
      emit(OtpFailure(ApiError.messageFrom(e)));
    }
  }
}
