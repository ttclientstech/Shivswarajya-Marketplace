import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository _authRepository;

  LoginBloc({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository(),
      super(const LoginState()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginOtpChanged>(_onOtpChanged);
    on<LoginSendOtp>(_onSendOtp);
    on<LoginVerifyOtp>(_onVerifyOtp);
  }

  void _onEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(email: event.email, status: LoginStatus.initial));
  }

  void _onOtpChanged(LoginOtpChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(otp: event.otp, status: LoginStatus.initial));
  }

  Future<void> _onSendOtp(LoginSendOtp event, Emitter<LoginState> emit) async {
    if (state.email.isEmpty) {
      emit(state.copyWith(errorMessage: 'Please enter your email'));
      return;
    }

    emit(state.copyWith(status: LoginStatus.loading));

    try {
      final success = await _authRepository.sendOtp(state.email);
      if (success) {
        emit(
          state.copyWith(
            status: LoginStatus.initial,
            isOtpSent: true,
            errorMessage: null, // Clear any previous error
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: 'Failed to send OTP',
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(status: LoginStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onVerifyOtp(
    LoginVerifyOtp event,
    Emitter<LoginState> emit,
  ) async {
    if (state.otp.isEmpty) {
      emit(state.copyWith(errorMessage: 'Please enter OTP'));
      return;
    }

    emit(state.copyWith(status: LoginStatus.loading));

    try {
      final response = await _authRepository.verifyOtp(state.email, state.otp);
      if (response['success'] == true) {
        final data = response['data'];
        print('Verify OTP Response Data: $data'); // Debugging
        final token = data is Map ? data['token'] : null;

        bool profileExists = false;
        if (token != null) {
          _authRepository.setToken(token); // Save token
          _authRepository.saveUserEmail(state.email); // Save email locally
          final profile = await _authRepository.getProfile(token);
          if (profile != null) {
            profileExists = true;
          }
        }

        emit(
          state.copyWith(
            status: LoginStatus.success,
            token: token,
            isProfileComplete: profileExists,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: 'Invalid OTP',
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(status: LoginStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
