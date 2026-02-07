import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeState()) {
    on<HomeDataRequested>(_onDataRequested);
  }

  Future<void> _onDataRequested(
    HomeDataRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      emit(
        state.copyWith(
          status: HomeStatus.loaded,
          categories: [
            'Fashion',
            'Electronics',
            'Home',
            'Beauty',
          ], // Matches screenshot
          trendingProducts: ['Product 1', 'Product 2'],
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.error));
    }
  }
}
