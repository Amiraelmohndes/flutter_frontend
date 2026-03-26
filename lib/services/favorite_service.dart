// lib/services/favorite_service.dart
import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/api_config.dart';
import '../models/models.dart';

class FavoriteService extends ChangeNotifier {
  List<Parking> _favorites = [];
  bool _loading = false;
  String? _error;

  List<Parking> get favorites => _favorites;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchFavorites() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.getList(ApiConfig.favorites);
      _favorites = data
          .whereType<Map<String, dynamic>>()
          .map((e) => Parking.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to load favorites';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> addFavorite(String parkingId) async {
    try {
      await ApiClient.post(ApiConfig.favoriteById(parkingId), {});
      // refresh القائمة
      await fetchFavorites();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Failed to add favorite';
      notifyListeners();
      return false;
    }
  }

  Future<bool> removeFavorite(String parkingId) async {
    try {
      await ApiClient.delete(ApiConfig.favoriteById(parkingId));
      _favorites.removeWhere((p) => p.id == parkingId);
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Failed to remove favorite';
      notifyListeners();
      return false;
    }
  }

  Future<bool> isFavorite(String parkingId) async {
    try {
      final data = await ApiClient.get(ApiConfig.favoriteCheck(parkingId));
      return data['is_favorite'] == true;
    } catch (_) {
      // fallback: تحقق محلياً
      return _favorites.any((p) => p.id == parkingId);
    }
  }

  bool isFavoriteLocal(String parkingId) {
    return _favorites.any((p) => p.id == parkingId);
  }

  Future<void> toggleFavorite(String parkingId) async {
    if (isFavoriteLocal(parkingId)) {
      await removeFavorite(parkingId);
    } else {
      await addFavorite(parkingId);
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}