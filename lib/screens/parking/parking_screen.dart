// lib/screens/parking/parking_screen.dart
import 'package:flutter/material.dart';
import 'filter_screen.dart';
import 'parking_detail_screen.dart';

class SearchResultsPage extends StatefulWidget {
  const SearchResultsPage({super.key});

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage> {
  int _selectedIndex = 1;
  String _sortBy = 'Recommended';

  final List<Map<String, dynamic>> _parkingSpots = [
    {
      'name': 'Central Plaza Garage',
      'address': '123 Market st, San Francisco',
      'distance': '40 m',
      'price': '10 EGP/hr',
      'type': 'Valet',
      'typeIcon': Icons.directions_car_outlined,
      'status': 'Available',
      'statusColor': Color(0xFF22C55E),
      'image': 'mall',
    },
    {
      'name': 'North Beach Public',
      'address': '735 Vallejo st, San Francisco',
      'distance': '100 m',
      'price': '15 EGP/hr',
      'type': 'Covered',
      'typeIcon': Icons.roofing_outlined,
      'status': 'Available',
      'statusColor': Color(0xFF22C55E),
      'image': 'outdoor',
    },
    {
      'name': 'Union Square Parking',
      'address': '333 Post st, San Francisco',
      'distance': '500 m',
      'price': '20 EGP/hr',
      'type': 'EV',
      'typeIcon': Icons.ev_station_outlined,
      'status': 'Full',
      'statusColor': Color(0xFFEF4444),
      'image': 'underground',
    },
    {
      'name': 'Financial District Lot',
      'address': '50 Fremont st, San Francisco',
      'distance': '1.2 km',
      'price': '8 EGP/hr',
      'type': 'Secure',
      'typeIcon': Icons.security_outlined,
      'status': 'Available',
      'statusColor': Color(0xFF22C55E),
      'image': 'street',
    },
    {
      'name': 'Embarcadero Parking',
      'address': '1 Ferry Building, San Francisco',
      'distance': '800 m',
      'price': '12 EGP/hr',
      'type': 'Covered',
      'typeIcon': Icons.roofing_outlined,
      'status': 'Available',
      'statusColor': Color(0xFF22C55E),
      'image': 'mall',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(),
            _buildFilterRow(),
            _buildResultsCount(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
                itemCount: _parkingSpots.length,
                itemBuilder: (context, index) =>
                    _buildParkingCard(_parkingSpots[index]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1D27),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF2A2D3E)),
              ),
              child: const Row(
                children: [
                  SizedBox(width: 14),
                  Icon(Icons.search, color: Color(0xFF8B90A8), size: 20),
                  SizedBox(width: 10),
                  Text(
                    'Search for parking...',
                    style: TextStyle(
                      color: Color(0xFF8B90A8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1D27),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF2A2D3E)),
            ),
            child: const Icon(
              Icons.tune_rounded,
              color: Color(0xFF8B90A8),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          // Sort by dropdown
          GestureDetector(
            onTap: () {
              setState(() {
                _sortBy = _sortBy == 'Recommended' ? 'Price' : 'Recommended';
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFF5B6BFF),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Sort by: $_sortBy',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Price filter
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1D27),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0xFF2A2D3E)),
            ),
            child: const Text(
              'Price',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsCount() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          '24 Parking Spots Found',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildParkingCard(Map<String, dynamic> spot) {
    final bool isFull = spot['status'] == 'Full';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2132),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF2A2D3E)),
      ),
      child: Row(
        children: [
          // Image thumbnail
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              bottomLeft: Radius.circular(18),
            ),
            child: Container(
              width: 95,
              height: 110,
              color: const Color(0xFF2A3045),
              child: _buildMapThumbnail(spot['image']),
            ),
          ),

          // Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    spot['name'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),

                  // Address
                  Text(
                    spot['address'],
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF8B90A8),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  // Distance & type
                  Row(
                    children: [
                      const Icon(
                        Icons.navigation_outlined,
                        size: 13,
                        color: Color(0xFF8B90A8),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        spot['distance'],
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF8B90A8),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        spot['typeIcon'] as IconData,
                        size: 13,
                        color: const Color(0xFF8B90A8),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        spot['type'],
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF8B90A8),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Price & status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        spot['price'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: (spot['statusColor'] as Color).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: (spot['statusColor'] as Color).withOpacity(0.4),
                          ),
                        ),
                        child: Text(
                          spot['status'],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: spot['statusColor'] as Color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapThumbnail(String type) {
    return CustomPaint(
      painter: _ThumbnailPainter(type: type),
      child: const SizedBox.expand(),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'Home'},
      {'icon': Icons.search_rounded, 'label': 'Search'},
      {'icon': Icons.map_outlined, 'label': 'Map'},
      {'icon': Icons.person_outline_rounded, 'label': 'Profile'},
    ];

    return Container(
      padding: EdgeInsets.only(
        left: 10,
        right: 10,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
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
                color: isActive
                    ? const Color(0xFF5B6BFF).withOpacity(0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    items[index]['icon'] as IconData,
                    color: isActive
                        ? const Color(0xFF7C8BFF)
                        : const Color(0xFF8B90A8),
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    items[index]['label'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: isActive
                          ? const Color(0xFF7C8BFF)
                          : const Color(0xFF8B90A8),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _ThumbnailPainter extends CustomPainter {
  final String type;
  const _ThumbnailPainter({required this.type});

  @override
  void paint(Canvas canvas, Size size) {
    // Background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF1E2840),
    );

    final roadPaint = Paint()
      ..color = const Color(0xFF3A4060)
      ..strokeWidth = 8;

    final roadPaint2 = Paint()
      ..color = const Color(0xFF2E3450)
      ..strokeWidth = 4;

    // Roads
    canvas.drawLine(
      Offset(0, size.height * 0.55),
      Offset(size.width, size.height * 0.55),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.45, 0),
      Offset(size.width * 0.45, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.25),
      Offset(size.width, size.height * 0.25),
      roadPaint2,
    );
    canvas.drawLine(
      Offset(size.width * 0.75, 0),
      Offset(size.width * 0.75, size.height),
      roadPaint2,
    );

    // Buildings
    final blockPaint = Paint()
      ..color = const Color(0xFF5B6BFF).withOpacity(0.35);
    final blockPaint2 = Paint()
      ..color = const Color(0xFF5B6BFF).withOpacity(0.2);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(8, 32, 24, 16),
        const Radius.circular(3),
      ),
      blockPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(54, 8, 18, 12),
        const Radius.circular(3),
      ),
      blockPaint2,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(60, 64, 22, 14),
        const Radius.circular(3),
      ),
      blockPaint,
    );

    // Pin
    final pinPaint = Paint()..color = const Color(0xFF5B6BFF);
    canvas.drawCircle(
      Offset(size.width * 0.45, size.height * 0.55),
      9,
      pinPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.45, size.height * 0.55),
      4,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}