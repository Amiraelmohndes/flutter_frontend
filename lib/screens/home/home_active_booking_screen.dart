import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const ParkingApp());
}

class ParkingApp extends StatelessWidget {
  const ParkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parking App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F1117),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Timer countdown — starts at 1:42:33
  int _secondsLeft = 1 * 3600 + 42 * 60 + 33;
  late Timer _timer;

  final List<Map<String, dynamic>> _parkingSpots = [
    {'name': 'Cairo Festival City Parking', 'distance': '450 m', 'spots': '23 spots'},
    {'name': 'Point 90 Mall Parking', 'distance': '300 m', 'spots': '11 spots'},
    {'name': 'Nasr City Open Lot', 'distance': '650 m', 'spots': '40 spots'},
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      } else {
        _timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get _timerString {
    final h = _secondsLeft ~/ 3600;
    final m = (_secondsLeft % 3600) ~/ 60;
    final s = _secondsLeft % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 160),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 16),
                  _buildActiveBookingCard(),
                  const SizedBox(height: 24),
                  _buildQuickActions(),
                  const SizedBox(height: 24),
                  _buildNearbyParking(),
                ],
              ),
            ),
          ),
          _buildBottomNav(),
        ],
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF5B6BFF), Color(0xFFA78BFA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          const Text(
            'Welcome, Amira',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const Spacer(),
          _iconBtn(Icons.search),
          const SizedBox(width: 10),
          _iconBtn(Icons.notifications_none_rounded),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon) {
    return Container(
      width: 38, height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D27),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF2A2D3E)),
      ),
      child: Icon(icon, color: const Color(0xFF8B90A8), size: 20),
    );
  }

  // ── Active Booking Card ────────────────────────────────────
  Widget _buildActiveBookingCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E2132),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF2A2D3E)),
        ),
        child: Column(
          children: [
            // Top bar — title + timer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFF2A2D3E))),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Active Booking',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  // Live timer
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
                        Text(
                          _timerString,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF22C55E),
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Body — parking info
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      // P icon
                      Container(
                        width: 50, height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A3A8F),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Center(
                          child: Text(
                            'P',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Metro Parking Garage',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: const [
                                Icon(Icons.location_on_outlined, size: 13, color: Color(0xFF8B90A8)),
                                SizedBox(width: 3),
                                Text(
                                  '123 Main St, Downtown',
                                  style: TextStyle(fontSize: 12, color: Color(0xFF8B90A8)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Buttons row
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5B6BFF),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                          ),
                          child: const Text('View Details', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // QR / expand button
                      Container(
                        width: 46, height: 46,
                        decoration: BoxDecoration(
                          color: const Color(0xFF222538),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF2A2D3E)),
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

  // ── Quick Actions ──────────────────────────────────────────
  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quick Actions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _actionCard(icon: Icons.receipt_long_outlined, label: 'My Booking')),
              const SizedBox(width: 12),
              Expanded(child: _actionCard(icon: Icons.credit_card_outlined, label: 'Payment')),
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
        color: const Color(0xFF1E2132),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2D3E)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(color: const Color(0xFF222538), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: Colors.white70, size: 22),
          ),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
        ],
      ),
    );
  }

  // ── Nearby Parking ─────────────────────────────────────────
  Widget _buildNearbyParking() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Nearby Parking', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              const Row(
                children: [
                  Text('View more', style: TextStyle(fontSize: 12, color: Color(0xFF7C8BFF), fontWeight: FontWeight.w500)),
                  Icon(Icons.chevron_right, color: Color(0xFF7C8BFF), size: 16),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _parkingSpots.length,
            itemBuilder: (context, index) => _parkingCard(_parkingSpots[index]),
          ),
        ),
      ],
    );
  }

  Widget _parkingCard(Map<String, dynamic> spot) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2132),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2D3E)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Map thumbnail
          ClipRRect(
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
            child: Container(
              height: 100,
              color: const Color(0xFF1E2840),
              child: CustomPaint(
                painter: _MapPainter(),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(spot['name'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(spot['distance'], style: const TextStyle(fontSize: 10, color: Color(0xFF8B90A8))),
                    Text(spot['spots'], style: const TextStyle(fontSize: 10, color: Color(0xFF22C55E), fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Bottom Nav ─────────────────────────────────────────────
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
        padding: EdgeInsets.only(left: 10, right: 10, top: 10, bottom: MediaQuery.of(context).padding.bottom + 8),
        decoration: const BoxDecoration(
          color: Color(0xFF1A1D27),
          border: Border(top: BorderSide(color: Color(0xFF2A2D3E))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final isActive = _selectedIndex == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedIndex = index),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF5B6BFF).withOpacity(0.15) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(items[index]['icon'] as IconData, color: isActive ? const Color(0xFF7C8BFF) : const Color(0xFF8B90A8), size: 22),
                    const SizedBox(height: 4),
                    Text(items[index]['label'] as String, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: isActive ? const Color(0xFF7C8BFF) : const Color(0xFF8B90A8))),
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

// ── Map thumbnail painter ──────────────────────────────────
class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final r1 = Paint()..color = const Color(0xFF3A4060)..strokeWidth = 7;
    final r2 = Paint()..color = const Color(0xFF2E3450)..strokeWidth = 3;
    final b  = Paint()..color = const Color(0xFF5B6BFF).withOpacity(0.4);

    canvas.drawLine(Offset(0, size.height * 0.55), Offset(size.width, size.height * 0.55), r1);
    canvas.drawLine(Offset(size.width * 0.48, 0), Offset(size.width * 0.48, size.height), r1);
    canvas.drawLine(Offset(0, size.height * 0.25), Offset(size.width, size.height * 0.25), r2);
    canvas.drawLine(Offset(size.width * 0.75, 0), Offset(size.width * 0.75, size.height), r2);

    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.55, size.height * 0.3, 14, 9), const Radius.circular(3)), b);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.1, size.height * 0.62, 12, 8), const Radius.circular(3)), b);

    canvas.drawCircle(Offset(size.width * 0.48, size.height * 0.55), 8, Paint()..color = const Color(0xFF5B6BFF));
    canvas.drawCircle(Offset(size.width * 0.48, size.height * 0.55), 3, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}