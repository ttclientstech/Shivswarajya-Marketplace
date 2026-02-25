import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shivswarajya_marketplace/core/models/shipping_address.dart';

class AddressRepository {
  final Dio _dio = Dio();
  final String _baseUrl =
      dotenv.env['BASE_URL'] ??
      'https://shivswarajya-backend.vercel.app/api/v1';

  Future<List<ShippingAddress>> getAddresses(String token) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/customer/address',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        final List<dynamic> data = response.data['data'];
        return data.map((json) => ShippingAddress.fromJson(json)).toList();
      } else {
        throw Exception(
          response.data['message'] ?? 'Failed to fetch addresses',
        );
      }
    } catch (e) {
      throw Exception('Error fetching addresses: $e');
    }
  }

  Future<ShippingAddress> addAddress(
    String token,
    Map<String, dynamic> addressData,
  ) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/customer/address',
        data: addressData,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        if (response.data['success'] == true) {
          return ShippingAddress.fromJson(response.data['data']);
        } else {
          throw Exception(response.data['message'] ?? 'Failed to add address');
        }
      } else {
        throw Exception('Failed to add address');
      }
    } catch (e) {
      if (e is DioException) {
        final msg = e.response?.data['message'] ?? e.message;
        throw Exception(msg);
      }
      throw Exception('Error adding address: $e');
    }
  }
}
