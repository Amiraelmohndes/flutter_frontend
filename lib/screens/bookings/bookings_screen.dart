// lib/screens/booking/bookings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/theme.dart';
import '../../models/models.dart';
import '../../services/booking_service.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingService>().fetchBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<BookingService>();

    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: service.isLoading
          ? const Center(child: CircularProgressIndicator())
          : service.bookings.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calendar_today_outlined,
                          size: 64, color: AppColors.textLight),
                      const SizedBox(height: 16),
                      const Text('No bookings yet',
                          style: TextStyle(
                              fontSize: 18,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      const Text('Book a parking spot to get started',
                          style: TextStyle(color: AppColors.textLight)),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () => service.fetchBookings(),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: service.bookings.length,
                    itemBuilder: (context, index) {
                      final booking = service.bookings[index];
                      return _BookingCard(booking: booking);
                    },
                  ),
                ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final Booking booking;
  const _BookingCard({required this.booking});

  Color get _statusColor {
    switch (booking.status) {
      case 'confirmed':
      case 'active':
        return AppColors.secondary;
      case 'completed':
        return AppColors.primary;
      case 'cancelled':
        return AppColors.error;
      case 'pending':
        return AppColors.accent;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    // bookings_screen يعمل DateTime.parse بنفسه - الـ model بيرجع String
    String formattedStart = '';
    String formattedEnd = '';
    try {
      final start = DateTime.parse(booking.startTime);
      final end = DateTime.parse(booking.endTime);
      formattedStart = DateFormat('MMM d, HH:mm').format(start);
      formattedEnd = DateFormat('HH:mm').format(end);
    } catch (_) {
      formattedStart = booking.startTime;
      formattedEnd = booking.endTime;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(booking.parkingName,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 16)),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    booking.status.toUpperCase(),
                    style: TextStyle(
                        color: _statusColor,
                        fontSize: 11,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on,
                    size: 14, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(booking.parkingAddress,
                      style: const TextStyle(
                          color: AppColors.textSecondary, fontSize: 13)),
                ),
              ],
            ),
            const Divider(height: 20),
            Row(
              children: [
                _infoChip(Icons.event_seat, 'Slot ${booking.slotNumber}'),
                const SizedBox(width: 12),
                _infoChip(Icons.layers, 'Floor ${booking.floor}'),
                const SizedBox(width: 12),
                _infoChip(Icons.directions_car, booking.vehiclePlate),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.schedule,
                    size: 14, color: AppColors.textSecondary),
                const SizedBox(width: 4),
                Text('$formattedStart - $formattedEnd',
                    style: const TextStyle(fontSize: 13)),
                const Spacer(),
                Text(
                  '${booking.totalAmount.toStringAsFixed(2)} ${booking.currency}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: AppColors.primary),
                ),
              ],
            ),
            if (booking.isActive) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _cancelBooking(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(color: AppColors.error),
                  ),
                  child: const Text('Cancel Booking'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textSecondary),
        const SizedBox(width: 3),
        Text(text,
            style: const TextStyle(
                fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }

  void _cancelBooking(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Booking'),
        content: const Text('Are you sure? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Yes, Cancel',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      final bs = context.read<BookingService>();
      final success = await bs.cancelBooking(booking.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(success ? 'Booking cancelled' : (bs.error ?? 'Failed')),
            backgroundColor: success ? AppColors.secondary : AppColors.error,
          ),
        );
      }
    }
  }
}