// lib/services/user_service.dart
import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/api_config.dart';
import '../models/models.dart';

class UserService extends ChangeNotifier {
  UserProfile? _profile;
  List<PaymentMethod> _paymentMethods = [];
  bool _loading = false;
  String? _error;

  UserProfile? get profile => _profile;
  List<PaymentMethod> get paymentMethods => _paymentMethods;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchProfile() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.get(ApiConfig.profile);
      _profile = UserProfile.fromJson(data);
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to load profile';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> updateProfile({
    String? name,
    String? phone,
    String? avatarUrl,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final body = <String, dynamic>{};
      if (name != null) body['name'] = name;
      if (phone != null) body['phone'] = phone;
      if (avatarUrl != null) body['avatar_url'] = avatarUrl;

      final data = await ApiClient.put(ApiConfig.profile, body);
      _profile = UserProfile.fromJson(data);
      notifyListeners();
      return null; // success
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Failed to update profile';
      return _error;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> completeProfile({
    required String phone,
    required String address,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.post(ApiConfig.profileComplete, {
        'phone': phone,
        'address': address,
      });
      _profile = UserProfile.fromJson(data);
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Failed to complete profile';
      return _error;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await ApiClient.put(ApiConfig.changePassword, {
        'current_password': currentPassword,
        'new_password': newPassword,
      });
      return null; // success
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Failed to change password';
      return _error;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  // ─── Payment Methods ───────────────────────────────────────────

  Future<void> fetchPaymentMethods() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.getList(ApiConfig.paymentMethods);
      _paymentMethods = data
          .whereType<Map<String, dynamic>>()
          .map((e) => PaymentMethod.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to load payment methods';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<PaymentMethod?> addPaymentMethod({
    required String type,
    required String details,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.post(ApiConfig.paymentMethods, {
        'type': type,
        'details': details,
      });
      final method = PaymentMethod.fromJson(data);
      _paymentMethods.add(method);
      notifyListeners();
      return method;
    } on ApiException catch (e) {
      _error = e.message;
      return null;
    } catch (e) {
      _error = 'Failed to add payment method';
      return null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> deletePaymentMethod(String methodId) async {
    try {
      await ApiClient.delete(ApiConfig.paymentMethodById(methodId));
      _paymentMethods.removeWhere((m) => m.id == methodId);
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Failed to delete payment method';
      notifyListeners();
      return false;
    }
  }

  Future<bool> setDefaultPaymentMethod(String methodId) async {
    try {
      await ApiClient.put(ApiConfig.paymentMethodDefault(methodId), {});
      for (final m in _paymentMethods) {
        m.isDefault = m.id == methodId;
      }
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      return false;
    }
  }

  PaymentMethod? get defaultPaymentMethod {
    try {
      return _paymentMethods.firstWhere((m) => m.isDefault);
    } catch (_) {
      return _paymentMethods.isNotEmpty ? _paymentMethods.first : null;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}