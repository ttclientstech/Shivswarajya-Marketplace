import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final Dio _dio = Dio();
  // Ensure BASE_URL is set in .env, otherwise fallback or error
  final String _baseUrl =
      dotenv.env['BASE_URL'] ??
      'https://shivswarajya-backend.vercel.app/api/v1';

  String? _token;
  String? get token => _token;

  String? _email;
  String? get email => _email;

  Future<void> setToken(String? token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    if (token != null) {
      await prefs.setString('auth_token', token);
    } else {
      await prefs.remove('auth_token');
    }
  }

  Future<void> saveUserEmail(String email) async {
    _email = email;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_email', email);
  }

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
    _email = prefs.getString('user_email');
  }

  Future<void> clearToken() async {
    _token = null;
    _email = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_email');
  }

  Future<bool> sendOtp(String email) async {
    try {
      final trimmedEmail = email.trim();
      print('Sending OTP to: "$trimmedEmail"');

      // Client-side validation
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      if (!emailRegex.hasMatch(trimmedEmail)) {
        throw Exception('Invalid email format');
      }

      final response = await _dio.post(
        '$_baseUrl/auth/login/send-otp',
        data: {'email': trimmedEmail, 'role': 'CUSTOMER'},
        options: Options(
          headers: {'Content-Type': 'application/json'},
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.statusCode == 400 || response.statusCode == 404) {
        print('Server Error (${response.statusCode}): ${response.data}');
        final data = response.data;
        if (data is Map) {
          final err = data['error'];
          if (err is Map) throw Exception(err['message']);
          if (data['message'] != null) throw Exception(data['message']);
        }
        throw Exception('Server returned ${response.statusCode}');
      }

      return response.data['success'] == true;
    } catch (e) {
      if (e is DioException) {
        throw Exception('Network Error: ${e.message}');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    try {
      final trimmedEmail = email.trim();
      final trimmedOtp = otp.trim();

      print('Verifying OTP for: "$trimmedEmail", OTP: "$trimmedOtp"');

      final response = await _dio.post(
        '$_baseUrl/auth/customer/verify-otp',
        data: {'email': trimmedEmail, 'otp': trimmedOtp, 'role': 'CUSTOMER'},
        options: Options(
          headers: {'Content-Type': 'application/json'},
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        print('Verify OTP Failed: ${response.data}');
        final data = response.data;
        if (data is Map) {
          final err = data['error'];
          if (err is Map) throw Exception(err['message']);
          if (data['message'] != null) throw Exception(data['message']);
        }
        throw Exception('Verification failed (${response.statusCode})');
      }

      if (response.data['success'] == true) {
        return response.data;
      } else {
        throw Exception(response.data['message'] ?? 'Verification failed');
      }
    } catch (e) {
      if (e is DioException) {
        throw Exception('Network Error: ${e.message}');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createProfile(
    Map<String, dynamic> profileData,
    String token,
  ) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/customer/profile/setup',
        data: profileData,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.data['success'] == true) {
        return response.data;
      } else {
        throw Exception(response.data['message'] ?? 'Failed to update profile');
      }
    } catch (e) {
      if (e is DioException) {
        print('Create Profile Error: ${e.response?.data}');
        print('Payload was: $profileData');
        final responseData = e.response?.data;
        if (responseData != null) {
          if (responseData is Map) {
            final msg =
                responseData['message'] ??
                responseData['error'] ??
                'Unknown Server Error';
            throw Exception(msg);
          } else {
            throw Exception('Server Error: $responseData');
          }
        }
      }
      throw Exception('Failed to create profile: $e');
    }
  }

  Future<Map<String, dynamic>?> getProfile(String token) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/customer/profile',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200 && response.data['success'] == true) {
        return response.data['data'];
      }
      return null;
    } catch (e) {
      // 404 or other errors mean profile might not exist
      return null;
    }
  }

  Future<bool> deleteAccount() async {
    try {
      // Mocking the API call
      /*
      final response = await _dio.delete(
        '$_baseUrl/customer/profile',
        options: Options(headers: {'Authorization': 'Bearer $_token'}),
      );
      return response.data['success'] == true;
      */
      await Future.delayed(const Duration(seconds: 1));
      await clearToken(); // Clear local session
      return true;
    } catch (e) {
      throw Exception('Failed to delete account: $e');
    }
  }
}
