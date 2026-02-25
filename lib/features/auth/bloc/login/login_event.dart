part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}

class LoginEmailChanged extends LoginEvent {
  final String email;
  const LoginEmailChanged(this.email);

  @override
  List<Object> get props => [email];
}

class LoginOtpChanged extends LoginEvent {
  final String otp;
  const LoginOtpChanged(this.otp);

  @override
  List<Object> get props => [otp];
}

class LoginSendOtp extends LoginEvent {}

class LoginVerifyOtp extends LoginEvent {}
