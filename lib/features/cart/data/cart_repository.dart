import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shivswarajya_marketplace/core/models/product.dart';
import 'package:shivswarajya_marketplace/features/cart/bloc/cart_bloc.dart'; // For CartItem

class CartRepository {
  final Dio _dio = Dio();
  final String _baseUrl =
      dotenv.env['BASE_URL'] ??
      'https://shivswarajya-backend.vercel.app/api/v1';

  // Get Cart
  Future<List<CartItem>> getCart(String token) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/customer/cart',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        final data = response.data['data'];
        final List<dynamic> items = data['items'] ?? [];

        return items.map((item) {
          final productData = item['product'];
          // Construct a Product object from the cart item data
          // We use priceSnapshot for price, and other fields from product object
          final product = Product(
            id: item['productId'] ?? '',
            name: productData != null
                ? productData['name'] ?? 'Unknown'
                : 'Unknown',
            description: '', // Not provided in cart response
            price: (item['priceSnapshot'] ?? 0)
                .toDouble(), // Use snapshot price
            image: productData != null ? productData['image'] ?? '' : '',
            category: '', // Not provided
            stockQuantity: productData != null ? productData['stock'] ?? 0 : 0,
            rating: 0, // Not provided
            images: productData != null && productData['image'] != null
                ? [productData['image']]
                : [],
          );

          final id = item['_id'] ?? '';
          print(
            'Mapped CartItem: ID=$id, Product=${product.name}, Qty=${item['quantity']}',
          );

          return CartItem(
            id: id,
            product: product,
            quantity: item['quantity'] ?? 1,
          );
        }).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Failed to fetch cart: $e');
    }
  }

  // Add to Cart
  Future<void> addToCart(String token, String productId, int quantity) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/customer/cart/add',
        data: {'productId': productId, 'quantity': quantity},
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Failed to add to cart: ${response.statusMessage}');
      }
      if (response.data['success'] != true) {
        throw Exception(response.data['message'] ?? 'Failed to add to cart');
      }
    } catch (e) {
      if (e is DioException) {
        final msg = e.response?.data['message'] ?? e.message ?? 'Unknown error';
        throw Exception('Failed to add to cart: $msg');
      }
      throw Exception('Failed to add to cart: $e');
    }
  }

  // Update Cart Item Quantity
  // Update Cart Item Quantity
  // Update Cart Item Quantity
  Future<void> updateCartItemQuantity(
    String token,
    String productId,
    int quantity,
  ) async {
    try {
      // API: {{baseurl}}/customer/cart/:productId
      // Method: PATCH
      // Payload: { "quantity": quantity }
      print('Updating cart item: $productId to quantity: $quantity');

      final response = await _dio.patch(
        '$_baseUrl/customer/cart/$productId',
        data: {'quantity': quantity},
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to update quantity: ${response.statusMessage}');
      }
      if (response.data['success'] != true) {
        throw Exception(
          response.data['message'] ?? 'Failed to update quantity',
        );
      }
    } catch (e) {
      if (e is DioException) {
        final msg = e.response?.data['message'] ?? e.message ?? 'Unknown error';
        throw Exception('Failed to update quantity: $msg');
      }
      throw Exception('Failed to update quantity: $e');
    }
  }

  // Remove from Cart
  Future<void> removeFromCart(String token, String productId) async {
    try {
      final response = await _dio.delete(
        '$_baseUrl/customer/cart/$productId',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode != 200) {
        throw Exception(
          'Failed to remove from cart: ${response.statusMessage}',
        );
      }
      if (response.data['success'] != true) {
        throw Exception(
          response.data['message'] ?? 'Failed to remove from cart',
        );
      }
    } catch (e) {
      if (e is DioException) {
        final msg = e.response?.data['message'] ?? e.message ?? 'Unknown error';
        throw Exception('Failed to remove from cart: $msg');
      }
      throw Exception('Failed to remove from cart: $e');
    }
  }
}
