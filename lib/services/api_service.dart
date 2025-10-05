import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  // Update this URL to match your Flask backend
  static const String baseUrl = 'http://localhost:5000/api';

  // For Android emulator, use: http://10.0.2.2:5000/api
  // For iOS simulator, use: http://localhost:5000/api
  // For physical device, use your computer's IP: http://192.168.x.x:5000/api

  static const Duration timeoutDuration = Duration(seconds: 30);

  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// Register a new user (vendor or driver)
  static Future<Map<String, dynamic>> registerUser(
    Map<String, dynamic> userData,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/register'),
            headers: headers,
            body: jsonEncode(userData),
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Select user type (vendor or driver)
  static Future<Map<String, dynamic>> selectUserType(String userType) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/user-type'),
            headers: headers,
            body: jsonEncode({'type': userType}),
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Get list of vendors
  static Future<Map<String, dynamic>> getVendors() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/vendors'), headers: headers)
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Get list of drivers
  static Future<Map<String, dynamic>> getDrivers() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/drivers'), headers: headers)
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Send OTP to phone number
  static Future<Map<String, dynamic>> sendOtp(Map<String, dynamic> data) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/send-otp'),
            headers: headers,
            body: jsonEncode(data),
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Verify OTP
  static Future<Map<String, dynamic>> verifyOtp(
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/verify-otp'),
            headers: headers,
            body: jsonEncode(data),
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Check backend status
  static Future<Map<String, dynamic>> checkStatus() async {
    try {
      final response = await http
          .get(Uri.parse('${baseUrl.replaceAll('/api', '')}'), headers: headers)
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Handle HTTP response
  static Map<String, dynamic> _handleResponse(http.Response response) {
    final Map<String, dynamic> data = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data;
    } else {
      throw ApiException(
        message: data['error'] ?? 'Unknown error occurred',
        statusCode: response.statusCode,
      );
    }
  }

  /// Handle errors
  static String _handleError(dynamic error) {
    if (error is SocketException) {
      return 'Network error: Please check your internet connection';
    } else if (error is HttpException) {
      return 'HTTP error: ${error.message}';
    } else if (error is FormatException) {
      return 'Data format error: Invalid response from server';
    } else if (error is ApiException) {
      return error.message;
    } else {
      return 'Unexpected error: ${error.toString()}';
    }
  }
}

/// Custom exception for API errors
class ApiException implements Exception {
  final String message;
  final int statusCode;

  const ApiException({required this.message, required this.statusCode});

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}
