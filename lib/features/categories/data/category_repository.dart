import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shivswarajya_marketplace/features/categories/data/category_model.dart';

class CategoryRepository {
  final Dio _dio = Dio();
  final String _baseUrl =
      dotenv.env['BASE_URL'] ??
      'https://shivswarajya-backend.vercel.app/api/v1';

  Future<List<CategoryModel>> getCategories({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/public/categories',
        queryParameters: {'page': page, 'limit': limit},
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        final List<dynamic> categoriesJson =
            response.data['data']['categories'];
        return categoriesJson
            .map((json) => CategoryModel.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load categories');
      }
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }
}
