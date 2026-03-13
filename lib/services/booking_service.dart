// lib/services/booking_service.dart
import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/api_config.dart';
import '../models/models.dart';

class BookingService extends ChangeNotifier {
  List<Booking> _bookings = [];
  ActiveBooking? _activeBooking;
  bool _loading = false;
  String? _error;

  List<Booking> get bookings => _bookings;
  ActiveBooking? get activeBooking => _activeBooking;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchBookings() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.getList(ApiConfig.bookings);
      _bookings = data
          .whereType<Map<String, dynamic>>()
          .map((e) => Booking.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to load bookings';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> fetchActiveBooking() async {
    try {
      final data = await ApiClient.get(ApiConfig.activeBooking);
      if (data.isNotEmpty && data.containsKey('id')) {
        _activeBooking = ActiveBooking.fromJson(data);
      } else {
        _activeBooking = null;
      }
    } on ApiException catch (e) {
      // 404 يعني مفيش حجز نشط - ده طبيعي
      if (e.statusCode == 404) {
        _activeBooking = null;
      }
    } catch (_) {
      _activeBooking = null;
    }
    notifyListeners();
  }

  Future<Booking?> createBooking({
    required String parkingId,
    required String slotId,
    required String vehiclePlate,
    required DateTime startTime,
    required DateTime endTime,
    String paymentMethod = 'card',
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.post(ApiConfig.bookings, {
        'parking_id': parkingId,
        'slot_id': slotId,
        'vehicle_plate': vehiclePlate,
        'start_time': startTime.toUtc().toIso8601String(),
        'end_time': endTime.toUtc().toIso8601String(),
        'payment_method': paymentMethod,
      });
      final booking = Booking.fromJson(data);
      _bookings.insert(0, booking);
      notifyListeners();
      return booking;
    } on ApiException catch (e) {
      _error = e.message;
      return null;
    } catch (e) {
      _error = 'Failed to create booking';
      return null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> cancelBooking(String bookingId) async {
    try {
      await ApiClient.post(ApiConfig.cancelBooking(bookingId), {});
      await fetchBookings(); // refresh القائمة
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Failed to cancel booking';
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}