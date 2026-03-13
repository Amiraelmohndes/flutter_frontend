// lib/screens/parking/parking_detail_screen.dart
import 'package:flutter/material.dart';
import 'select_spot_screen.dart';

class ParkingDetailsPage extends StatefulWidget {
  const ParkingDetailsPage({super.key});

  @override
  State<ParkingDetailsPage> createState() => _ParkingDetailsPageState();
}

class _ParkingDetailsPageState extends State<ParkingDetailsPage> {
  bool _isFavorite = false;

  final List<Map<String, dynamic>> _amenities = [
    {'icon': Icons.garage_outlined,       'label': 'Covered'},
    {'icon': Icons.videocam_outlined,     'label': 'CCTV'},
    {'icon': Icons.ev_station_outlined,   'label': 'EV charger'},
    {'icon': Icons.accessible_outlined,   'label': 'Accessible'},
    {'icon': Icons.wifi_outlined,         'label': 'WiFi'},
    {'icon': Icons.local_car_wash_outlined,'label': 'Car Wash'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildSliverAppBar(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBadgeAndRating(),
                      const SizedBox(height: 16),
                      _buildLocation(),
                      const SizedBox(height: 20),
                      _buildInfoCards(),
                      const SizedBox(height: 24),
                      _buildAmenities(),
                      const SizedBox(height: 24),
                      _buildDescription(),
                      const SizedBox(height: 24),
                      _buildOpenHours(),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Fixed bottom button
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: _buildSelectSpotButton(),
          ),
        ],
      ),
    );
  }

  // ── Sliver App Bar with hero image ─────────────────────────
  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 220,
      pinned: true,
      backgroundColor: const Color(0xFF0F1117),
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 16),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () => setState(() => _isFavorite = !_isFavorite),
          child: Container(
            margin: const EdgeInsets.all(10),
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: _isFavorite ? Colors.redAccent : Colors.white,
              size: 20,
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          'Parking Details',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 56, bottom: 14),
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Hero image placeholder with gradient overlay
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1E2560), Color(0xFF3B47CC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: CustomPaint(painter: _CityScapePainter()),
            ),
            // Gradient overlay bottom
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xFF0F1117)],
                  stops: [0.5, 1.0],
                ),
              ),
            ),
            // Title overlay
            const Positioned(
              bottom: 40,
              left: 20,
              child: Text(
                'Cairo Festival city',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Badge & Rating ─────────────────────────────────────────
  Widget _buildBadgeAndRating() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF22C55E).withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF22C55E).withOpacity(0.4)),
          ),
          child: const Text(
            '24/7 Access',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF22C55E)),
          ),
        ),
        const Spacer(),
        const Icon(Icons.star_rounded, color: Color(0xFFFBBF24), size: 18),
        const SizedBox(width: 4),
        const Text(
          '4.3',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        const SizedBox(width: 4),
        const Text(
          '(128 reviews)',
          style: TextStyle(fontSize: 12, color: Color(0xFF8B90A8)),
        ),
      ],
    );
  }

  // ── Location ───────────────────────────────────────────────
  Widget _buildLocation() {
    return Row(
      children: const [
        Icon(Icons.location_on_rounded, color: Color(0xFF5B6BFF), size: 18),
        SizedBox(width: 6),
        Text(
          'New Cairo, Egypt',
          style: TextStyle(fontSize: 14, color: Color(0xFF8B90A8), fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  // ── Info Cards (Price + Available) ────────────────────────
  Widget _buildInfoCards() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2132),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF2A2D3E)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.attach_money_rounded, color: Color(0xFF5B6BFF), size: 18),
                    SizedBox(width: 6),
                    Text('Price', style: TextStyle(fontSize: 12, color: Color(0xFF8B90A8))),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  '20 EGP / hr',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2132),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF2A2D3E)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.local_parking_rounded, color: Color(0xFF5B6BFF), size: 18),
                    SizedBox(width: 6),
                    Text('Available', style: TextStyle(fontSize: 12, color: Color(0xFF8B90A8))),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  '12 spots',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── Amenities ──────────────────────────────────────────────
  Widget _buildAmenities() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Amenities', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _amenities.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            final a = _amenities[index];
            return Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1E2132),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF2A2D3E)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(a['icon'] as IconData, color: const Color(0xFF7C8BFF), size: 26),
                  const SizedBox(height: 7),
                  Text(
                    a['label'] as String,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFFCBCFE8)),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  // ── Description ────────────────────────────────────────────
  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('About', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
        SizedBox(height: 10),
        Text(
          'Cairo Festival City parking offers a safe, modern, and spacious parking facility with 24/7 access. '
          'Equipped with CCTV surveillance, EV charging stations, and covered bays to keep your vehicle protected.',
          style: TextStyle(fontSize: 13, color: Color(0xFF8B90A8), height: 1.6),
        ),
      ],
    );
  }

  // ── Open Hours ─────────────────────────────────────────────
  Widget _buildOpenHours() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Opening Hours', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E2132),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF2A2D3E)),
          ),
          child: Column(
            children: [
              _hourRow('Monday – Friday', '6:00 AM – 11:00 PM'),
              const Divider(color: Color(0xFF2A2D3E), height: 20),
              _hourRow('Saturday – Sunday', '7:00 AM – 10:00 PM'),
              const Divider(color: Color(0xFF2A2D3E), height: 20),
              _hourRow('Public Holidays', '24/7 Open', highlight: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _hourRow(String day, String time, {bool highlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(day, style: const TextStyle(fontSize: 13, color: Color(0xFF8B90A8))),
        Text(
          time,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: highlight ? const Color(0xFF22C55E) : Colors.white,
          ),
        ),
      ],
    );
  }

  // ── Select Spot Button ─────────────────────────────────────
  Widget _buildSelectSpotButton() {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(context).padding.bottom + 16),
      decoration: const BoxDecoration(
        color: Color(0xFF0F1117),
        border: Border(top: BorderSide(color: Color(0xFF1E2132))),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SelectParkingSpotScreen())),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5B6BFF),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
          child: const Text('Select Spot', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}

// ── Cityscape painter ──────────────────────────────────────
class _CityScapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // Sky gradient already from container, draw buildings
    final buildingColor = Colors.white.withOpacity(0.07);
    paint.color = buildingColor;

    // Buildings silhouette
    final buildings = [
      Rect.fromLTWH(0, size.height * 0.4, 60, size.height * 0.6),
      Rect.fromLTWH(55, size.height * 0.3, 40, size.height * 0.7),
      Rect.fromLTWH(90, size.height * 0.45, 50, size.height * 0.55),
      Rect.fromLTWH(135, size.height * 0.25, 35, size.height * 0.75),
      Rect.fromLTWH(165, size.height * 0.35, 55, size.height * 0.65),
      Rect.fromLTWH(215, size.height * 0.2, 45, size.height * 0.8),
      Rect.fromLTWH(255, size.height * 0.38, 60, size.height * 0.62),
      Rect.fromLTWH(310, size.height * 0.28, 40, size.height * 0.72),
      Rect.fromLTWH(345, size.height * 0.42, 55, size.height * 0.58),
    ];

    for (final b in buildings) {
      canvas.drawRect(b, paint);
    }

    // Windows
    paint.color = Colors.white.withOpacity(0.15);
    for (int col = 0; col < 12; col++) {
      for (int row = 0; row < 6; row++) {
        canvas.drawRect(
          Rect.fromLTWH(col * 32.0 + 8, row * 20.0 + size.height * 0.25, 10, 7),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}