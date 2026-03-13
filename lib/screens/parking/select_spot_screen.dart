// lib/screens/parking/select_spot_screen.dart
import 'package:flutter/material.dart';
import 'review_summary_screen.dart';

enum SpotStatus { available, occupied, selected }

class ParkingSpot {
  final String id;
  SpotStatus status;

  ParkingSpot({required this.id, required this.status});
}

// ─── Screen ──────────────────────────────────────────────────────────────────

class SelectParkingSpotScreen extends StatefulWidget {
  const SelectParkingSpotScreen({super.key});

  @override
  State<SelectParkingSpotScreen> createState() =>
      _SelectParkingSpotScreenState();
}

class _SelectParkingSpotScreenState extends State<SelectParkingSpotScreen> {
  int _selectedFloor = 0;
  String? _selectedSpotId = 'A05';

  // Floor plans: list of rows, each row is a list of spots (null = aisle)
  // Layout mirrors the screenshot grid
  final List<List<ParkingSpot?>> _spots = [
    // Row 0 – top row (left side + right side)
    [
      ParkingSpot(id: 'A01', status: SpotStatus.occupied),
      ParkingSpot(id: 'A02', status: SpotStatus.occupied),
      null, // aisle
      ParkingSpot(id: 'A03', status: SpotStatus.available),
      ParkingSpot(id: 'A04', status: SpotStatus.occupied),
    ],
    // Row 1
    [
      ParkingSpot(id: 'A05', status: SpotStatus.selected),
      ParkingSpot(id: 'A06', status: SpotStatus.occupied),
      null,
      ParkingSpot(id: 'A05', status: SpotStatus.selected), // visual duplicate
      ParkingSpot(id: 'B02', status: SpotStatus.occupied),
    ],
    // Row 2
    [
      ParkingSpot(id: 'E01', status: SpotStatus.occupied),
      ParkingSpot(id: 'E02', status: SpotStatus.available),
      null,
      ParkingSpot(id: 'B01', status: SpotStatus.available),
      ParkingSpot(id: 'B03', status: SpotStatus.occupied),
    ],
    // Row 3
    [
      ParkingSpot(id: 'E03', status: SpotStatus.occupied),
      ParkingSpot(id: 'E04', status: SpotStatus.available),
      null,
      ParkingSpot(id: 'C01', status: SpotStatus.occupied),
      ParkingSpot(id: 'C02', status: SpotStatus.occupied),
    ],
  ];

  // Rebuild a clean floor plan with the selected spot highlighted
  List<List<ParkingSpot?>> get _floorSpots {
    // For demo all floors show same layout
    return _spots.map((row) {
      return row.map((spot) {
        if (spot == null) return null;
        final status = spot.id == _selectedSpotId
            ? SpotStatus.selected
            : spot.status == SpotStatus.selected
                ? SpotStatus.available
                : spot.status;
        return ParkingSpot(id: spot.id, status: status);
      }).toList();
    }).toList();
  }

  void _onSpotTap(ParkingSpot spot) {
    if (spot.status == SpotStatus.occupied) return;
    setState(() {
      _selectedSpotId = spot.id;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(),
            _buildLocationCard(),
            _buildFloorTabs(),
            Expanded(child: _buildParkingGrid()),
            _buildLegend(),
            _buildContinueButton(),
          ],
        ),
      ),
    );
  }

  // ── App Bar ────────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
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
          const Text(
            'Select Parking Spot',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ── Location card ──────────────────────────────────────────────────────────
  Widget _buildLocationCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E2A3A)),
      ),
      child: Row(
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 52,
              height: 52,
              color: const Color(0xFF1A2035),
              child: const Icon(Icons.local_parking,
                  color: Color(0xFF1565C0), size: 30),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Cairo Festival City',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Today, 14:00 – 16:00 (2h)',
                style: TextStyle(
                  color: Color(0xFF546E7A),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Floor tabs ─────────────────────────────────────────────────────────────
  Widget _buildFloorTabs() {
    final floors = ['1st Floor', '2nd Floor', '3rd Floor'];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: List.generate(floors.length, (i) {
          final selected = _selectedFloor == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedFloor = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 10),
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFF1565C0)
                    : const Color(0xFF111827),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected
                      ? const Color(0xFF1565C0)
                      : const Color(0xFF1E2A3A),
                ),
              ),
              child: Text(
                floors[i],
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF78909C),
                  fontSize: 13,
                  fontWeight:
                      selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // ── Parking grid ───────────────────────────────────────────────────────────
  Widget _buildParkingGrid() {
    final spots = _floorSpots;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        children: [
          // Entry arrow
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Entry',
                style: TextStyle(
                  color: Color(0xFF90A4AE),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const Icon(Icons.arrow_downward,
              color: Color(0xFF90A4AE), size: 20),
          const SizedBox(height: 8),
          // Grid rows
          ...spots.map((row) => _buildRow(row)),
        ],
      ),
    );
  }

  Widget _buildRow(List<ParkingSpot?> row) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: row.map((spot) {
          if (spot == null) {
            // Aisle
            return const SizedBox(width: 36);
          }
          return _SpotCard(
            spot: spot,
            onTap: () => _onSpotTap(spot),
          );
        }).toList(),
      ),
    );
  }

  // ── Legend ─────────────────────────────────────────────────────────────────
  Widget _buildLegend() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _legendItem(const Color(0xFF1A2A3A), label: 'Available'),
          const SizedBox(width: 20),
          _legendItem(const Color(0xFF1E3A5A), label: 'Selected',
              border: const Color(0xFF1565C0)),
          const SizedBox(width: 20),
          _legendItem(const Color(0xFF1A2035), label: 'Occupied',
              hasCarIcon: true),
        ],
      ),
    );
  }

  Widget _legendItem(Color color,
      {required String label, Color? border, bool hasCarIcon = false}) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: border != null
                ? Border.all(color: border, width: 1.5)
                : null,
          ),
          child: hasCarIcon
              ? const Icon(Icons.directions_car,
                  color: Color(0xFF546E7A), size: 12)
              : null,
        ),
        const SizedBox(width: 6),
        Text(label,
            style: const TextStyle(
                color: Color(0xFF78909C), fontSize: 11)),
      ],
    );
  }

  // ── Continue button ────────────────────────────────────────────────────────
  Widget _buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: _selectedSpotId == null
              ? null
              : () {
                  // Handle continue
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1565C0),
            disabledBackgroundColor: const Color(0xFF1A2035),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 0,
          ),
          child: const Text(
            'Continue',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Spot Card Widget ─────────────────────────────────────────────────────────

class _SpotCard extends StatelessWidget {
  final ParkingSpot spot;
  final VoidCallback onTap;

  const _SpotCard({required this.spot, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isSelected = spot.status == SpotStatus.selected;
    final isOccupied = spot.status == SpotStatus.occupied;

    Color bgColor;
    Color borderColor;
    Color labelColor;

    if (isSelected) {
      bgColor = const Color(0xFF1E3A5A);
      borderColor = const Color(0xFF1565C0);
      labelColor = const Color(0xFF29B6F6);
    } else if (isOccupied) {
      bgColor = const Color(0xFF141C2A);
      borderColor = const Color(0xFF1A2A3A);
      labelColor = const Color(0xFF37474F);
    } else {
      bgColor = const Color(0xFF1A2A3A);
      borderColor = const Color(0xFF1E3A5A);
      labelColor = const Color(0xFF90A4AE);
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 64,
        height: 80,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF1565C0).withOpacity(0.3),
                    blurRadius: 12,
                    spreadRadius: 2,
                  )
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_car,
              color: isOccupied
                  ? const Color(0xFF37474F)
                  : isSelected
                      ? const Color(0xFF29B6F6)
                      : const Color(0xFF546E7A),
              size: 28,
            ),
            const SizedBox(height: 6),
            Text(
              spot.id,
              style: TextStyle(
                color: labelColor,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}