import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:equatable/equatable.dart';

import 'package:shivswarajya_marketplace/features/categories/data/category_repository.dart';
import 'package:shivswarajya_marketplace/features/categories/data/product_repository.dart';
import 'package:shivswarajya_marketplace/features/home/models/home_category_data.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final CategoryRepository _categoryRepository = CategoryRepository();
  final ProductRepository _productRepository = ProductRepository();

  HomeBloc() : super(const HomeState()) {
    on<HomeDataRequested>(_onDataRequested);
  }

  Future<void> _onDataRequested(
    HomeDataRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      // 1. Fetch Categories
      final allCategories = await _categoryRepository.getCategories();

      // Filter active categories
      final activeCategories = allCategories.where((c) => c.isActive).toList();

      if (activeCategories.isEmpty) {
        emit(state.copyWith(status: HomeStatus.loaded, hotCategories: []));
        return;
      }

      // 2. Select up to 3 categories that HAVE products
      // Shuffle first to get random categories
      activeCategories.shuffle();

      final hotCategoriesData = <HomeCategoryData>[];

      for (final category in activeCategories) {
        // Stop if we found 3 valid categories
        if (hotCategoriesData.length >= 3) break;

        try {
          final products = await _productRepository.getProductsByCategory(
            category.id,
            limit:
                1000, // Fetch more to ensure we find matching products since filtering is client-side
          );

          if (products.isNotEmpty) {
            // Take top 4 or fewer
            final displayProducts = products.take(4).toList();

            hotCategoriesData.add(
              HomeCategoryData(
                categoryName: category.name,
                products: displayProducts,
              ),
            );
          }
        } catch (e) {
          // Ignore error for a single category, continue with others
          print('Error fetching products for category ${category.name}: $e');
        }
      }

      emit(
        state.copyWith(
          status: HomeStatus.loaded,
          hotCategories: hotCategoriesData,
        ),
      );
    } catch (e) {
      print('Error in HomeBloc: $e');
      emit(state.copyWith(status: HomeStatus.error));
    }
  }
}
