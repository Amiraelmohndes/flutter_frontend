// lib/screens/home/home_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../../services/booking_service.dart';
import '../../services/parking_service.dart';
import '../../models/models.dart';
import '../map/map_screen.dart';
import '../parking/parking_screen.dart';
import '../profile/profile_screen.dart';
import '../bookings/bookings_screen.dart';
import '../payment/payment_methods_screen.dart';
import '../notification/notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ParkingService>().fetchNearbyParking();
    });
  }

  void _onNavTap(int index) {
    if (index == _selectedIndex) return;
    switch (index) {
      case 0:
        setState(() => _selectedIndex = 0);
        break;
      case 1:
        Navigator.push(context, MaterialPageRoute(builder: (_) => const MapPage()));
        break;
      case 2:
        Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingsScreen()));
        break;
      case 3:
        Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookingService = context.watch<BookingService>();
    final hasActiveBooking = bookingService.activeBooking != null;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 16),
                  if (hasActiveBooking) ...[
                    _buildActiveBookingCard(bookingService),
                    const SizedBox(height: 24),
                  ] else ...[
                    _buildHeroBanner(),
                    const SizedBox(height: 24),
                  ],
                  _buildQuickActions(),
                  const SizedBox(height: 24),
                  _buildNearbyParking(),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          _buildBottomNav(),
        ],
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────
  Widget _buildHeader() {
    final user = context.read<AuthService>().user;
    final firstName = user?.name.split(' ').first ?? 'User';

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF1E1E1E),
              border: Border.all(color: const Color(0xFF2E2E2E)),
            ),
            child: const Icon(Icons.person_outline_rounded,
                color: Color(0xFF9E9E9E), size: 22),
          ),
          const SizedBox(width: 12),
          RichText(
            text: TextSpan(
              children: [
                const TextSpan(
                  text: 'Welcome, ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: Colors.white),
                ),
                TextSpan(
                  text: firstName,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
                ),
              ],
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SearchResultsPage())),
            child: _iconBtn(Icons.search_rounded),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const NotificationScreen())),
            child: Stack(
              children: [
                _iconBtn(Icons.notifications_none_rounded),
                Positioned(
                  top: 2, right: 2,
                  child: Container(
                    width: 8, height: 8,
                    decoration: const BoxDecoration(
                        color: Color(0xFFEF4444), shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon) {
    return Container(
      width: 38, height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF2E2E2E)),
      ),
      child: Icon(icon, color: const Color(0xFF9E9E9E), size: 20),
    );
  }

  // ── Hero Banner ──────────────────────────────────────────
  Widget _buildHeroBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF1A2550), Color(0xFF1E4A8A), Color(0xFF2C78C1)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -30, left: -20,
              child: Container(
                width: 130, height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.04),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Text('🔍🚗', style: TextStyle(fontSize: 26)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SearchResultsPage()),
                      ),
                      icon: const Icon(Icons.search, size: 16),
                      label: const Text('Find Nearby Parking',
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2C78C1),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Active Booking Card ──────────────────────────────────
  Widget _buildActiveBookingCard(BookingService bookingService) {
    final active = bookingService.activeBooking!;
    final remaining = active.remainingTime;
    final timerStr =
        '${remaining.inHours.toString().padLeft(2, '0')}:${(remaining.inMinutes % 60).toString().padLeft(2, '0')}:${(remaining.inSeconds % 60).toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF2E2E2E)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFF2E2E2E))),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Active Booking',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF22C55E).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF22C55E).withOpacity(0.4)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.timer_outlined, color: Color(0xFF22C55E), size: 14),
                        const SizedBox(width: 5),
                        Text(timerStr,
                            style: const TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF22C55E))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50, height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A5276),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Center(
                          child: Text('P',
                              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white)),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(active.parkingName,
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.location_on_outlined, size: 13, color: Color(0xFF9E9E9E)),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(active.parkingAddress,
                                      style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.push(context,
                              MaterialPageRoute(builder: (_) => const BookingsScreen())),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2C78C1),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                          ),
                          child: const Text('View Details',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 46, height: 46,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2E2E2E),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF2E2E2E)),
                        ),
                        child: const Icon(Icons.qr_code_2_rounded, color: Colors.white, size: 24),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Quick Actions 2×2 ────────────────────────────────────
  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quick Actions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const BookingsScreen())),
                  child: _actionCard(icon: Icons.receipt_long_outlined, label: 'My Booking'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const PaymentMethodsPage())),
                  child: _actionCard(icon: Icons.credit_card_outlined, label: 'Payment'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {},
                  child: _actionCard(icon: Icons.directions_car_outlined, label: 'My Cars'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: const Color(0xFF1E1E1E),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (_) => _buildSupportSheet(),
                    );
                  },
                  child: _actionCard(icon: Icons.headset_mic_outlined, label: 'Support'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionCard({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2E2E2E)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFF2E2E2E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white70, size: 22),
          ),
          const SizedBox(height: 10),
          Text(label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildSupportSheet() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFF3A3A3A),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Support',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 20),
          _supportOption(Icons.chat_bubble_outline_rounded, 'Live Chat', 'Chat with our support team'),
          const SizedBox(height: 12),
          _supportOption(Icons.email_outlined, 'Email Us', 'support@parkify.com'),
          const SizedBox(height: 12),
          _supportOption(Icons.phone_outlined, 'Call Us', '+20 100 000 0000'),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _supportOption(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2E2E2E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF3A3A3A)),
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF2C78C1).withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF2C78C1), size: 20),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
              Text(subtitle,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Color(0xFF9E9E9E)),
        ],
      ),
    );
  }

  // ── Nearby Parking ───────────────────────────────────────
  Widget _buildNearbyParking() {
    final parkingService = context.watch<ParkingService>();
    final List<Parking> spots = parkingService.nearbyParkings;
    final isLoading = parkingService.isLoading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Nearby Parking',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SearchResultsPage())),
                child: const Row(
                  children: [
                    Text('View more',
                        style: TextStyle(fontSize: 12, color: Color(0xFF2C78C1), fontWeight: FontWeight.w500)),
                    Icon(Icons.chevron_right, color: Color(0xFF2C78C1), size: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        if (isLoading)
          const SizedBox(
            height: 160,
            child: Center(
              child: CircularProgressIndicator(color: Color(0xFF2C78C1), strokeWidth: 2.5),
            ),
          )
        else if (spots.isEmpty)
          SizedBox(
            height: 160,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.local_parking_outlined, color: Colors.grey[700], size: 40),
                  const SizedBox(height: 10),
                  const Text('No parking spots found nearby',
                      style: TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),
          )
        else
          SizedBox(
            height: 210,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: spots.length,
              itemBuilder: (context, index) => _parkingCard(spots[index]),
            ),
          ),
      ],
    );
  }

  Widget _parkingCard(Parking spot) {
    final availableText = '${spot.availableSlots ?? '--'} spots';

    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const SearchResultsPage())),
      child: Container(
        width: 165,
        margin: const EdgeInsets.only(right: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF2E2E2E)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: SizedBox(
                height: 110,
                width: double.infinity,
                child: CustomPaint(
                  painter: _MapPainter(),
                  child: Center(
                    child: Container(
                      width: 24, height: 24,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C78C1),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: const Color(0xFF2C78C1).withOpacity(0.5),
                              blurRadius: 8)
                        ],
                      ),
                      child: const Icon(Icons.local_parking, color: Colors.white, size: 13),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(spot.name,
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white, height: 1.3),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(spot.address ?? '',
                          style: const TextStyle(fontSize: 10, color: Color(0xFF9E9E9E)),
                          overflow: TextOverflow.ellipsis),
                      Text(availableText,
                          style: const TextStyle(
                              fontSize: 10, color: Color(0xFF22C55E), fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Bottom Nav ───────────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'Home'},
      {'icon': Icons.location_on_outlined, 'label': 'Spots'},
      {'icon': Icons.map_outlined, 'label': 'Map'},
      {'icon': Icons.person_outline_rounded, 'label': 'Profile'},
    ];

    return Positioned(
      bottom: 0, left: 0, right: 0,
      child: Container(
        padding: EdgeInsets.only(
            left: 10, right: 10, top: 10,
            bottom: MediaQuery.of(context).padding.bottom + 8),
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E),
          border: Border(top: BorderSide(color: Color(0xFF2E2E2E))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final isActive = _selectedIndex == index;
            return GestureDetector(
              onTap: () => _onNavTap(index),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF2C78C1).withOpacity(0.15)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(items[index]['icon'] as IconData,
                        color: isActive ? const Color(0xFF2C78C1) : const Color(0xFF9E9E9E),
                        size: 22),
                    const SizedBox(height: 4),
                    Text(items[index]['label'] as String,
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: isActive ? const Color(0xFF2C78C1) : const Color(0xFF9E9E9E))),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ── Map Painter ──────────────────────────────────────────
class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF1A1A2E),
    );
    final r1 = Paint()..color = const Color(0xFF2A3A4A)..strokeWidth = 7;
    final r2 = Paint()..color = const Color(0xFF1E2A3A)..strokeWidth = 3;
    final b  = Paint()..color = const Color(0xFF2C78C1).withOpacity(0.35);

    canvas.drawLine(Offset(0, size.height * 0.55), Offset(size.width, size.height * 0.55), r1);
    canvas.drawLine(Offset(size.width * 0.48, 0), Offset(size.width * 0.48, size.height), r1);
    canvas.drawLine(Offset(0, size.height * 0.25), Offset(size.width, size.height * 0.25), r2);
    canvas.drawLine(Offset(size.width * 0.75, 0), Offset(size.width * 0.75, size.height), r2);

    canvas.drawRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.55, size.height * 0.28, 16, 10),
        const Radius.circular(3)), b);
    canvas.drawRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.1, size.height * 0.62, 14, 9),
        const Radius.circular(3)), b);
    canvas.drawRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.2, size.height * 0.3, 12, 8),
        const Radius.circular(3)), b);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}