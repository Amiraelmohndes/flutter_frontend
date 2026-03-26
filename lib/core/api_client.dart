// lib/core/api_client.dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiClient {
  static String? _token;

  static void setToken(String? token) {
    _token = token;
  }

  static Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  // ══════════════════════════════════════════════
  //  GET → Map
  // ══════════════════════════════════════════════
  static Future<Map<String, dynamic>> get(String url) async {
    try {
      final response = await http
          .get(Uri.parse(url), headers: _headers)
          .timeout(const Duration(seconds: 15));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(0, 'No internet connection');
    } on HttpException {
      throw ApiException(0, 'Server not reachable');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(0, 'Connection failed');
    }
  }

  // ══════════════════════════════════════════════
  //  GET → List
  // ══════════════════════════════════════════════
  static Future<List<dynamic>> getList(String url) async {
    try {
      final response = await http
          .get(Uri.parse(url), headers: _headers)
          .timeout(const Duration(seconds: 15));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (response.body.isEmpty) return [];
        final body = jsonDecode(response.body);
        if (body is List) return body;
        if (body is Map) {
          if (body['data'] is List) return body['data'];
          if (body['items'] is List) return body['items'];
          if (body['results'] is List) return body['results'];
        }
        return [];
      }
      throw ApiException(response.statusCode, _parseError(response.body));
    } on SocketException {
      throw ApiException(0, 'No internet connection');
    } on HttpException {
      throw ApiException(0, 'Server not reachable');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(0, 'Connection failed');
    }
  }

  // ══════════════════════════════════════════════
  //  POST
  // ══════════════════════════════════════════════
  static Future<Map<String, dynamic>> post(
      String url, Map<String, dynamic> body) async {
    try {
      final response = await http
          .post(Uri.parse(url), headers: _headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 15));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(0, 'No internet connection');
    } on HttpException {
      throw ApiException(0, 'Server not reachable');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(0, 'Connection failed');
    }
  }

  // ══════════════════════════════════════════════
  //  PUT
  // ══════════════════════════════════════════════
  static Future<Map<String, dynamic>> put(
      String url, Map<String, dynamic> body) async {
    try {
      final response = await http
          .put(Uri.parse(url), headers: _headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 15));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(0, 'No internet connection');
    } on HttpException {
      throw ApiException(0, 'Server not reachable');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(0, 'Connection failed');
    }
  }

  // ══════════════════════════════════════════════
  //  DELETE
  // ══════════════════════════════════════════════
  static Future<void> delete(String url) async {
    try {
      final response = await http
          .delete(Uri.parse(url), headers: _headers)
          .timeout(const Duration(seconds: 15));
      if (response.statusCode >= 200 && response.statusCode < 300) return;
      throw ApiException(response.statusCode, _parseError(response.body));
    } on SocketException {
      throw ApiException(0, 'No internet connection');
    } on HttpException {
      throw ApiException(0, 'Server not reachable');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(0, 'Connection failed');
    }
  }

  // ══════════════════════════════════════════════
  //  PATCH
  // ══════════════════════════════════════════════
  static Future<Map<String, dynamic>> patch(
      String url, Map<String, dynamic> body) async {
    try {
      final response = await http
          .patch(Uri.parse(url), headers: _headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 15));
      return _handleResponse(response);
    } on SocketException {
      throw ApiException(0, 'No internet connection');
    } on HttpException {
      throw ApiException(0, 'Server not reachable');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(0, 'Connection failed');
    }
  }

  // ══════════════════════════════════════════════
  //  Response Handler
  // ══════════════════════════════════════════════
  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return {};
      final body = jsonDecode(response.body);
      if (body is Map<String, dynamic>) return body;
      return {'data': body};
    }

    final errorMessage = _parseError(response.body);
    switch (response.statusCode) {
      case 400:
        throw ApiException(400, errorMessage.isNotEmpty ? errorMessage : 'Invalid request');
      case 401:
        throw ApiException(401, 'Invalid email or password');
      case 403:
        throw ApiException(403, 'Access denied');
      case 404:
        throw ApiException(404, errorMessage.isNotEmpty ? errorMessage : 'Not found');
      case 409:
        throw ApiException(409, errorMessage.isNotEmpty ? errorMessage : 'Already exists');
      case 422:
        throw ApiException(422, _parseValidationError(response.body));
      case 500:
        throw ApiException(500, 'Server error. Please try again later.');
      default:
        throw ApiException(response.statusCode, errorMessage);
    }
  }

  static String _parseError(String body) {
    try {
      final json = jsonDecode(body);
      if (json is Map) {
        return json['detail']?.toString() ??
            json['message']?.toString() ??
            json['error']?.toString() ??
            '';
      }
    } catch (_) {}
    return body.length > 100 ? '' : body;
  }

  static String _parseValidationError(String body) {
    try {
      final json = jsonDecode(body);
      if (json['detail'] is List) {
        final errors = json['detail'] as List;
        if (errors.isNotEmpty) {
          final firstError = errors.first;
          return firstError['msg']?.toString() ?? 'Validation error';
        }
      }
      return json['detail']?.toString() ?? 'Invalid data';
    } catch (_) {
      return 'Invalid data provided';
    }
  }
}

class ApiException implements Exception {
  final int statusCode;
  final String message;
  ApiException(this.statusCode, this.message);

  @override
  String toString() => 'ApiException($statusCode): $message';
}