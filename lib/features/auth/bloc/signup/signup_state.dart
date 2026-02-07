part of 'signup_bloc.dart';

enum SignupStatus { initial, loading, success, failure }

class SignupState extends Equatable {
  final String name;
  final String email;
  final String password;
  final SignupStatus status;
  final String? errorMessage;

  const SignupState({
    this.name = '',
    this.email = '',
    this.password = '',
    this.status = SignupStatus.initial,
    this.errorMessage,
  });

  SignupState copyWith({
    String? name,
    String? email,
    String? password,
    SignupStatus? status,
    String? errorMessage,
  }) {
    return SignupState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [name, email, password, status, errorMessage];
}
