part of 'home_bloc.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<HomeCategoryData> hotCategories;

  const HomeState({
    this.status = HomeStatus.initial,
    this.hotCategories = const [],
  });

  HomeState copyWith({
    HomeStatus? status,
    List<HomeCategoryData>? hotCategories,
  }) {
    return HomeState(
      status: status ?? this.status,
      hotCategories: hotCategories ?? this.hotCategories,
    );
  }

  @override
  List<Object> get props => [status, hotCategories];
}
