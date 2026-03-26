// lib/services/car_service.dart
import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/api_config.dart';
import '../models/models.dart';

class CarService extends ChangeNotifier {
  List<Car> _cars = [];
  bool _loading = false;
  String? _error;

  List<Car> get cars => _cars;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchCars() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.getList(ApiConfig.cars);
      _cars = data
          .whereType<Map<String, dynamic>>()
          .map((e) => Car.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to load cars';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<Car?> addCar({
    required String plate,
    required String make,
    required String model,
    required String color,
    required int year,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.post(ApiConfig.cars, {
        'plate': plate,
        'make': make,
        'model': model,
        'color': color,
        'year': year,
      });
      final car = Car.fromJson(data);
      _cars.add(car);
      notifyListeners();
      return car;
    } on ApiException catch (e) {
      _error = e.message;
      return null;
    } catch (e) {
      _error = 'Failed to add car';
      return null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<Car?> updateCar(
    String carId, {
    String? plate,
    String? make,
    String? model,
    String? color,
    int? year,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final body = <String, dynamic>{};
      if (plate != null) body['plate'] = plate;
      if (make != null) body['make'] = make;
      if (model != null) body['model'] = model;
      if (color != null) body['color'] = color;
      if (year != null) body['year'] = year;

      final data = await ApiClient.put(ApiConfig.carById(carId), body);
      final updated = Car.fromJson(data);
      final idx = _cars.indexWhere((c) => c.id == carId);
      if (idx != -1) _cars[idx] = updated;
      notifyListeners();
      return updated;
    } on ApiException catch (e) {
      _error = e.message;
      return null;
    } catch (e) {
      _error = 'Failed to update car';
      return null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteCar(String carId) async {
    try {
      await ApiClient.delete(ApiConfig.carById(carId));
      _cars.removeWhere((c) => c.id == carId);
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Failed to delete car';
      notifyListeners();
      return false;
    }
  }

  Future<bool> setDefaultCar(String carId) async {
    try {
      await ApiClient.post(ApiConfig.carDefault(carId), {});
      // حدّث الـ default محلياً
      for (final car in _cars) {
        car.isDefault = car.id == carId;
      }
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Failed to set default car';
      notifyListeners();
      return false;
    }
  }

  Car? get defaultCar {
    try {
      return _cars.firstWhere((c) => c.isDefault);
    } catch (_) {
      return _cars.isNotEmpty ? _cars.first : null;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}