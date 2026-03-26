// lib/services/support_service.dart
import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/api_config.dart';
import '../models/models.dart';

class SupportService extends ChangeNotifier {
  List<SupportTicket> _tickets = [];
  bool _loading = false;
  String? _error;

  List<SupportTicket> get tickets => _tickets;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchTickets() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.getList(ApiConfig.supportTickets);
      _tickets = data
          .whereType<Map<String, dynamic>>()
          .map((e) => SupportTicket.fromJson(e))
          .toList();
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Failed to load support tickets';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<SupportTicket?> createTicket({
    required String subject,
    required String message,
    String category = 'general',
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final data = await ApiClient.post(ApiConfig.supportTickets, {
        'subject': subject,
        'message': message,
        'category': category,
      });
      final ticket = SupportTicket.fromJson(data);
      _tickets.insert(0, ticket);
      notifyListeners();
      return ticket;
    } on ApiException catch (e) {
      _error = e.message;
      return null;
    } catch (e) {
      _error = 'Failed to create ticket';
      return null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<SupportTicket?> fetchTicketById(String ticketId) async {
    try {
      final data = await ApiClient.get(ApiConfig.supportTicketById(ticketId));
      return SupportTicket.fromJson(data);
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return null;
    } catch (e) {
      return null;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}