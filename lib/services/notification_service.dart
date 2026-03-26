// lib/services/notification_service.dart
import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/api_config.dart';
import '../models/models.dart';

class NotificationService extends ChangeNotifier {
  List<AppNotification> _notifications = [];
  int _unreadCount = 0;
  bool _loading = false;
  String? _error;

  List<AppNotification> get notifications => _notifications;
  int get unreadCount => _unreadCount;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchNotifications() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.getList(ApiConfig.notifications);
      _notifications = data
          .whereType<Map<String, dynamic>>()
          .map((e) => AppNotification.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to load notifications';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> fetchUnreadCount() async {
    try {
      final data = await ApiClient.get(ApiConfig.notificationsUnreadCount);
      _unreadCount = (data['count'] ?? data['unread_count'] ?? 0) as int;
      notifyListeners();
    } on ApiException catch (_) {
      _unreadCount = 0;
    } catch (_) {
      _unreadCount = 0;
    }
  }

  Future<bool> markAsRead(String notificationId) async {
    try {
      await ApiClient.put(ApiConfig.notificationRead(notificationId), {});
      final idx = _notifications.indexWhere((n) => n.id == notificationId);
      if (idx != -1 && !_notifications[idx].isRead) {
        _notifications[idx] = _notifications[idx].copyWith(isRead: true);
        if (_unreadCount > 0) _unreadCount--;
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

  Future<bool> markAllAsRead() async {
    try {
      await ApiClient.put(ApiConfig.notificationsReadAll, {});
      _notifications = _notifications
          .map((n) => n.copyWith(isRead: true))
          .toList();
      _unreadCount = 0;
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

  Future<bool> deleteNotification(String notificationId) async {
    try {
      await ApiClient.delete(ApiConfig.notificationById(notificationId));
      final removed = _notifications.firstWhere(
        (n) => n.id == notificationId,
        orElse: () => throw Exception('not found'),
      );
      if (!removed.isRead && _unreadCount > 0) _unreadCount--;
      _notifications.removeWhere((n) => n.id == notificationId);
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

  void clearError() {
    _error = null;
    notifyListeners();
  }
}