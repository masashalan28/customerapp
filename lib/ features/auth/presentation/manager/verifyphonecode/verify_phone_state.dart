abstract class VerifyPhoneState {}

class VerifyInitial extends VerifyPhoneState {}

class VerifyLoading extends VerifyPhoneState {}

class VerifySuccess extends VerifyPhoneState {
  final String message;
  final String resetToken;

  VerifySuccess(this.message, this.resetToken);
}

class VerifyFailure extends VerifyPhoneState {
  final String message;

  VerifyFailure(this.message);
}
class VerifyResendSuccess extends VerifyPhoneState {
  final String message;

  VerifyResendSuccess(this.message);
}


