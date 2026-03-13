// lib/services/parking_service.dart
import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/api_config.dart';
import '../models/models.dart';

class ParkingService extends ChangeNotifier {
  List<Parking> _parkings = [];
  List<Parking> _nearbyParkings = [];
  List<ParkingSlot> _slots = [];
  Parking? _selectedParking;
  bool _loading = false;
  String? _error;

  List<Parking> get parkings => _parkings;
  List<Parking> get nearbyParkings => _nearbyParkings;
  List<ParkingSlot> get slots => _slots;
  Parking? get selectedParking => _selectedParking;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchAllParkings() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.getList(ApiConfig.parkings);
      _parkings = data
          .whereType<Map<String, dynamic>>()
          .map((e) => Parking.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to load parkings';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// يجيب الـ nearby parking —
  /// دلوقتي بيجيب كل الـ parkings من الـ backend (بدون GPS).
  /// لما يتوفر الـ hardware، غيّر السطر الـ TODO لـ searchNearby(lat, lon)
  Future<void> fetchNearbyParking() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      // TODO: لما يتوفر GPS على الجهاز، استبدل السطر ده بـ:
      // final position = await Geolocator.getCurrentPosition();
      // await searchNearby(position.latitude, position.longitude);
      // _nearbyParkings = _parkings;

      // دلوقتي: جيب كل الـ parkings وحطهم كـ nearby
      final data = await ApiClient.getList(ApiConfig.parkings);
      _nearbyParkings = data
          .whereType<Map<String, dynamic>>()
          .map((e) => Parking.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
      _nearbyParkings = [];
    } catch (e) {
      _error = 'Failed to load nearby parkings';
      _nearbyParkings = [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> searchNearby(
    double lat,
    double lon, {
    double radiusKm = 50,
    String sortBy = 'distance',
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final url =
          '${ApiConfig.parkingSearch}?latitude=$lat&longitude=$lon&radius_km=$radiusKm&sort_by=$sortBy';
      final data = await ApiClient.getList(url);
      _parkings = data
          .whereType<Map<String, dynamic>>()
          .map((e) => Parking.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to search parkings';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<Parking?> fetchParkingById(String id) async {
    try {
      final data = await ApiClient.get(ApiConfig.parkingById(id));
      _selectedParking = Parking.fromJson(data);
      notifyListeners();
      return _selectedParking;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> fetchSlots(String parkingId, {bool availableOnly = false}) async {
    _loading = true;
    notifyListeners();
    try {
      final url = availableOnly
          ? ApiConfig.parkingSlotsAvailable(parkingId)
          : ApiConfig.parkingSlots(parkingId);
      final data = await ApiClient.getList(url);
      _slots = data
          .whereType<Map<String, dynamic>>()
          .map((e) => ParkingSlot.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
      _slots = [];
    } catch (e) {
      _slots = [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearSlots() {
    _slots = [];
    notifyListeners();
  }
}