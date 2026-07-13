abstract class PhoneLoginState {}

class PhoneLoginInitial extends PhoneLoginState {}

class PhoneLoginLoading extends PhoneLoginState {}

class PhoneLoginOtpSent extends PhoneLoginState {}

class PhoneLoginFailure extends PhoneLoginState {
  final String message;
  PhoneLoginFailure(this.message);
}
