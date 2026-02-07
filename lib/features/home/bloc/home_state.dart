part of 'home_bloc.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<String> categories; // Placeholder for now
  final List<String> trendingProducts; // Placeholder

  const HomeState({
    this.status = HomeStatus.initial,
    this.categories = const [],
    this.trendingProducts = const [],
  });

  HomeState copyWith({
    HomeStatus? status,
    List<String>? categories,
    List<String>? trendingProducts,
  }) {
    return HomeState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      trendingProducts: trendingProducts ?? this.trendingProducts,
    );
  }

  @override
  List<Object> get props => [status, categories, trendingProducts];
}
