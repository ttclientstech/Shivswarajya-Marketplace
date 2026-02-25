part of 'login_bloc.dart';

enum LoginStatus { initial, loading, success, failure }

class LoginState extends Equatable {
  final String email;
  final String otp;
  final LoginStatus status;
  final bool isOtpSent;
  final String? errorMessage;
  final String? token;
  final bool isProfileComplete;

  const LoginState({
    this.email = '',
    this.otp = '',
    this.status = LoginStatus.initial,
    this.isOtpSent = false,
    this.errorMessage,
    this.token,
    this.isProfileComplete = false,
  });

  LoginState copyWith({
    String? email,
    String? otp,
    LoginStatus? status,
    bool? isOtpSent,
    String? errorMessage,
    String? token,
    bool? isProfileComplete,
  }) {
    return LoginState(
      email: email ?? this.email,
      otp: otp ?? this.otp,
      status: status ?? this.status,
      isOtpSent: isOtpSent ?? this.isOtpSent,
      errorMessage: errorMessage ?? this.errorMessage,
      token: token ?? this.token,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
    );
  }

  @override
  List<Object?> get props => [
    email,
    otp,
    status,
    isOtpSent,
    errorMessage,
    token,
  ];
}
