// lib/screens/notification/notification_screen.dart
import 'package:flutter/material.dart';

// Data model
class NotificationItem {
  final String title;
  final String body;
  final String time;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final bool hasRedDot;
  final String? actionLabel;

  const NotificationItem({
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    this.hasRedDot = false,
    this.actionLabel,
  });
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _todayItems = [
    NotificationItem(
      title: 'Booking Successful!',
      body:
          'You have successfully booked a slot at Metro Parking Garage for 2 hours.',
      time: '7m ago',
      icon: Icons.local_parking,
      iconColor: Colors.white,
      iconBg: Color(0xFF1565C0),
      hasRedDot: true,
      actionLabel: 'View Ticket',
    ),
    NotificationItem(
      title: 'Payment Confirmed',
      body: 'Payment of \$12.50 was successful via Apple Pay.',
      time: '8m ago',
      icon: Icons.check,
      iconColor: Colors.white,
      iconBg: Color(0xFF2E7D32),
      hasRedDot: true,
    ),
  ];

  static const _yesterdayItems = [
    NotificationItem(
      title: '30% Off Your Next Park',
      body:
          'Use code PARK30 to get 30% discount on your next booking this weekend!',
      time: '1d ago',
      icon: Icons.local_offer,
      iconColor: Color(0xFFFF7043),
      iconBg: Color(0xFF2A1A10),
    ),
    NotificationItem(
      title: 'Account Security',
      body: 'We\'ve updated our privacy policy and terms of service. Please review',
      time: '1d ago',
      icon: Icons.security,
      iconColor: Color(0xFF29B6F6),
      iconBg: Color(0xFF0D2030),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const SizedBox(height: 8),
                  _buildSectionHeader('Today'),
                  const SizedBox(height: 8),
                  ..._todayItems.map((item) => _NotificationCard(item: item)),
                  const SizedBox(height: 20),
                  _buildSectionHeader('Yesterday'),
                  const SizedBox(height: 8),
                  ..._yesterdayItems
                      .map((item) => _NotificationCard(item: item)),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
      child: Row(
        children: [
          GestureDetector(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF1A2035),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_ios_new,
                  color: Colors.white, size: 18),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              'Notification',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(0xFF90A4AE),
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationItem item;

  const _NotificationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF1E2A3A),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: item.iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: item.iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.time,
                      style: const TextStyle(
                        color: Color(0xFF546E7A),
                        fontSize: 11,
                      ),
                    ),
                    if (item.hasRedDot) ...[
                      const SizedBox(width: 6),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE53935),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 5),
                // Body text
                Text(
                  item.body,
                  style: const TextStyle(
                    color: Color(0xFF78909C),
                    fontSize: 12.5,
                    height: 1.45,
                  ),
                ),
                // Optional action label
                if (item.actionLabel != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    item.actionLabel!,
                    style: const TextStyle(
                      color: Color(0xFF29B6F6),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}