import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shivswarajya_marketplace/core/models/order.dart';

class OrderRepository {
  final Dio _dio = Dio();
  final String _baseUrl =
      dotenv.env['BASE_URL'] ??
      'https://shivswarajya-backend.vercel.app/api/v1';

  Future<List<Order>> getOrders(String token) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/customer/orders',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        final List<dynamic> ordersJson = response.data['data']['orders'];
        return ordersJson.map((json) => Order.fromJson(json)).toList();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to fetch orders');
      }
    } catch (e) {
      throw Exception('Error fetching orders: $e');
    }
  }

  Future<Order> getOrderDetails(String token, String orderId) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/customer/orders/$orderId',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        return Order.fromJson(response.data['data']);
      } else {
        throw Exception(
          response.data['message'] ?? 'Failed to fetch order details',
        );
      }
    } catch (e) {
      throw Exception('Error fetching order details: $e');
    }
  }
}
