import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shivswarajya_marketplace/core/models/order.dart';

class CheckoutRepository {
  final Dio _dio = Dio();
  final String _baseUrl =
      dotenv.env['BASE_URL'] ??
      'https://shivswarajya-backend.vercel.app/api/v1';

  Future<Order> placeOrder(
    String token,
    String addressId,
    String paymentMethod,
  ) async {
    print(
      'CheckoutRepository: placeOrder called. AddressId: $addressId, Method: $paymentMethod',
    );
    try {
      final response = await _dio.post(
        '$_baseUrl/customer/orders/checkout',
        data: {'addressId': addressId, 'paymentMethod': paymentMethod},
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      print('CheckoutRepository: Response code: ${response.statusCode}');
      print('CheckoutRepository: Response data: ${response.data}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (response.data['success'] == true) {
          try {
            return Order.fromJson(response.data['data']);
          } catch (e) {
            print('CheckoutRepository: Error parsing Order JSON: $e');
            throw Exception('Failed to parse order response: $e');
          }
        } else {
          throw Exception(response.data['message'] ?? 'Failed to place order');
        }
      } else {
        throw Exception(
          'Failed to place order: ${response.statusCode} ${response.statusMessage}',
        );
      }
    } catch (e) {
      print('CheckoutRepository: Dio/General Error: $e');
      if (e is DioException) {
        final msg = e.response?.data['message'] ?? e.message;
        throw Exception(msg);
      }
      throw Exception('Error placing order: $e');
    }
  }
}
