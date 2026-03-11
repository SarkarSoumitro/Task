import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../errors/failures.dart';

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    try {
      final uri = Uri.parse('${AppConstants.baseUrl}$endpoint');
      final response = await _client
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              ...?headers,
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));

      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on HttpException {
      throw const ServerFailure();
    } on FormatException {
      throw const ServerFailure('Invalid response format.');
    } catch (e) {
      if (e is Failure) rethrow;
      throw const UnknownFailure();
    }
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? queryParams,
    Map<String, String>? headers,
    String? token,
  }) async {
    try {
      var uri = Uri.parse('${AppConstants.baseUrl}$endpoint');
      if (queryParams != null) {
        uri = uri.replace(queryParameters: queryParams);
      }

      final reqHeaders = <String, String>{
        'Content-Type': 'application/json',
        ...?headers,
      };

      if (token != null) {
        reqHeaders['Authorization'] = 'Bearer $token';
      }

      final response = await _client
          .get(uri, headers: reqHeaders)
          .timeout(const Duration(seconds: 15));

      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on HttpException {
      throw const ServerFailure();
    } on FormatException {
      throw const ServerFailure('Invalid response format.');
    } catch (e) {
      if (e is Failure) rethrow;
      throw const UnknownFailure();
    }
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else if (response.statusCode == 400) {
      throw const AuthFailure('Invalid credentials. Please try again.');
    } else if (response.statusCode == 401) {
      throw const AuthFailure('Unauthorized. Please login again.');
    } else if (response.statusCode >= 500) {
      throw const ServerFailure('Server error. Please try again later.');
    } else {
      throw ServerFailure('Request failed: ${response.statusCode}');
    }
  }
}
