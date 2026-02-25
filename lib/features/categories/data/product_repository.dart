import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shivswarajya_marketplace/core/models/product.dart';

class ProductRepository {
  final Dio _dio = Dio();
  final String _baseUrl =
      dotenv.env['BASE_URL'] ??
      'https://shivswarajya-backend.vercel.app/api/v1';

  Future<List<Product>> getProductsByCategory(
    String categoryId, {
    int page = 1,
    int limit = 100, // Fetch more to filter client-side
  }) async {
    try {
      print('🔍 Fetching products for category ID: $categoryId');
      final response = await _dio.get(
        '$_baseUrl/public/products',
        queryParameters: {
          'page': page,
          'limit': limit,
          // API doesn't support category filtering, we'll filter client-side
        },
      );

      print('📦 API Response Status: ${response.statusCode}');

      if (response.statusCode == 200 && response.data['success'] == true) {
        final List<dynamic> productsJson = response.data['data']['products'];
        print('✅ Fetched ${productsJson.length} total products');

        // Debug: Show first product's raw JSON to see what fields are included
        if (productsJson.isNotEmpty) {
          print('🔍 First product JSON keys: ${productsJson[0].keys.toList()}');
          print(
            '🔍 First product description field: "${productsJson[0]['description']}"',
          );
        }

        // Filter products by categoryId on client side
        final filteredProducts = productsJson.where((json) {
          final productCategoryId = json['categoryId'];
          if (productCategoryId is Map) {
            final catId = productCategoryId['_id'];
            return catId == categoryId;
          }
          return false;
        }).toList();

        print(
          '✅ Found ${filteredProducts.length} products for category $categoryId',
        );
        return filteredProducts.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      print('❌ Error fetching products: $e');
      throw Exception('Error fetching products: $e');
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/public/products',
        queryParameters: {'limit': 100, 'search': query},
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        final List<dynamic> productsJson = response.data['data']['products'];
        return productsJson.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search products');
      }
    } catch (e) {
      throw Exception('Error searching products: $e');
    }
  }

  Future<Product?> getProductById(String productId) async {
    try {
      print('🔍 Fetching full details for product: $productId');
      final response = await _dio.get('$_baseUrl/public/products/$productId');

      if (response.statusCode == 200 && response.data['success'] == true) {
        final productJson = response.data['data'];
        print('✅ Fetched product details with description');
        return Product.fromJson(productJson);
      } else {
        throw Exception('Failed to load product details');
      }
    } catch (e) {
      print('❌ Error fetching product details: $e');
      return null;
    }
  }
}
