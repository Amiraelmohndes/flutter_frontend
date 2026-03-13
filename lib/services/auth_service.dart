// lib/services/auth_service.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/api_client.dart';
import '../core/api_config.dart';
import '../models/models.dart';

class AuthService extends ChangeNotifier {
  User? _user;
  String? _token;
  String? _refreshToken;
  bool _loading = false;

  User? get user => _user;
  String? get token => _token;
  bool get isAuthenticated => _token != null && _user != null;
  bool get isAdmin => _user?.isAdmin ?? false;
  bool get isLoading => _loading;

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('access_token');
    _refreshToken = prefs.getString('refresh_token');
    final userId = prefs.getString('user_id');
    final userEmail = prefs.getString('user_email');
    final userName = prefs.getString('user_name');
    final userRole = prefs.getString('user_role');

    if (_token != null && userId != null && userId.isNotEmpty) {
      _user = User(
        id: userId,
        email: userEmail ?? '',
        name: userName ?? '',
        role: userRole ?? 'user',
      );
      ApiClient.setToken(_token);
    }
    notifyListeners();
  }

  Future<void> _saveToken(TokenResponse response) async {
    final prefs = await SharedPreferences.getInstance();

    // تأكد إن الـ token مش فاضي قبل الحفظ
    if (response.accessToken.isEmpty) {
      throw Exception('Invalid token received from server');
    }

    await prefs.setString('access_token', response.accessToken);
    await prefs.setString('refresh_token', response.refreshToken);
    await prefs.setString('user_id', response.user.id);
    await prefs.setString('user_email', response.user.email);
    await prefs.setString('user_name', response.user.name);
    await prefs.setString('user_role', response.user.role);

    _token = response.accessToken;
    _refreshToken = response.refreshToken;
    _user = response.user;
    ApiClient.setToken(_token);
    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    _loading = true;
    notifyListeners();
    try {
      final data = await ApiClient.post(
        ApiConfig.login,
        {'email': email, 'password': password},
      );
      final response = TokenResponse.fromJson(data);
      await _saveToken(response);
      return null; // success
    } on ApiException catch (e) {
      return e.message;
    } catch (e) {
      return 'Connection failed. Make sure the backend is running.';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> register(String email, String name, String password) async {
    _loading = true;
    notifyListeners();
    try {
      final data = await ApiClient.post(
        ApiConfig.register,
        {'email': email, 'name': name, 'password': password},
      );
      final response = TokenResponse.fromJson(data);
      await _saveToken(response);
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (e) {
      return 'Connection failed. Make sure the backend is running.';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> forgotPasswordEmail(String email) async {
    _loading = true;
    notifyListeners();
    try {
      await ApiClient.post(
        ApiConfig.forgotPasswordEmail,
        {'email': email},
      );
      return null; // success
    } on ApiException catch (e) {
      return e.message;
    } catch (e) {
      return 'Connection failed. Make sure the backend is running.';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> verifyCode(String email, String code) async {
    _loading = true;
    notifyListeners();
    try {
      await ApiClient.post(
        ApiConfig.verifyCode,
        {'email': email, 'code': code},
      );
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (e) {
      return 'Connection failed. Make sure the backend is running.';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> resetPassword(String email, String code, String newPassword) async {
    _loading = true;
    notifyListeners();
    try {
      await ApiClient.post(
        ApiConfig.resetPassword,
        {'email': email, 'code': code, 'new_password': newPassword},
      );
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (e) {
      return 'Connection failed. Make sure the backend is running.';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _token = null;
    _refreshToken = null;
    _user = null;
    ApiClient.setToken(null);
    notifyListeners();
  }
}