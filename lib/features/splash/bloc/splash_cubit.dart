import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  void checkAuth() async {
    emit(SplashLoading());
    // Simulate delay or auth check
    await Future.delayed(const Duration(seconds: 3));
    emit(SplashLoaded());
  }
}
