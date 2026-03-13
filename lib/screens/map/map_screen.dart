// lib/screens/map/map_screen.dart
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../parking/parking_screen.dart';
import '../parking/parking_detail_screen.dart';
import '../parking/filter_screen.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _mapController;
  int _selectedIndex = 2;

  // Egypt center
  static const CameraPosition _initialCamera = CameraPosition(
    target: LatLng(26.8206, 30.8025),
    zoom: 6.0,
  );

  // Parking spots as map markers
  final List<Map<String, dynamic>> _parkingSpots = [
    {
      'id': 'p1',
      'name': 'Central Plaza Garage',
      'address': '123 Market st, Cairo',
      'price': '10 EGP/hr',
      'spots': 23,
      'status': 'Available',
      'lat': 30.0444,
      'lng': 31.2357,
      'color': BitmapDescriptor.hueRed,
    },
    {
      'id': 'p2',
      'name': 'North Beach Public',
      'address': '735 Vallejo st, Alexandria',
      'price': '15 EGP/hr',
      'spots': 11,
      'status': 'Available',
      'lat': 31.2001,
      'lng': 29.9187,
      'color': BitmapDescriptor.hueBlue,
    },
    {
      'id': 'p3',
      'name': 'Union Square Parking',
      'address': '333 Post st, Cairo',
      'price': '20 EGP/hr',
      'spots': 0,
      'status': 'Full',
      'lat': 30.0600,
      'lng': 31.2500,
      'color': BitmapDescriptor.hueOrange,
    },
    {
      'id': 'p4',
      'name': 'Port Said Parking',
      'address': 'Port Said',
      'price': '8 EGP/hr',
      'spots': 40,
      'status': 'Available',
      'lat': 31.2653,
      'lng': 32.3019,
      'color': BitmapDescriptor.hueGreen,
    },
    {
      'id': 'p5',
      'name': 'Ismailia Lot',
      'address': 'Ismailia',
      'price': '6 EGP/hr',
      'spots': 15,
      'status': 'Available',
      'lat': 30.5965,
      'lng': 32.2715,
      'color': BitmapDescriptor.hueViolet,
    },
  ];

  Set<Marker> _markers = {};
  Map<String, dynamic>? _selectedSpot;

  @override
  void initState() {
    super.initState();
    _buildMarkers();
  }

  Future<void> _buildMarkers() async {
    final Set<Marker> markers = {};
    for (final spot in _parkingSpots) {
      markers.add(
        Marker(
          markerId: MarkerId(spot['id']),
          position: LatLng(spot['lat'], spot['lng']),
          icon: BitmapDescriptor.defaultMarkerWithHue(spot['color']),
          infoWindow: InfoWindow(title: spot['name']),
          onTap: () {
            setState(() => _selectedSpot = spot);
          },
        ),
      );
    }
    setState(() => _markers = markers);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            initialCameraPosition: _initialCamera,
            markers: _markers,
            onMapCreated: (controller) => _mapController = controller,
            mapType: MapType.normal,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            onTap: (_) => setState(() => _selectedSpot = null),
          ),

          // Search bar overlay
          SafeArea(
            child: _buildSearchBar(),
          ),

          // Left FABs (locate, zoom in, zoom out)
          Positioned(
            left: 16,
            bottom: 160,
            child: Column(
              children: [
                _mapFab(
                  Icons.my_location_rounded,
                  onTap: () {
                    _mapController?.animateCamera(
                      CameraUpdate.newLatLngZoom(
                        const LatLng(30.0444, 31.2357),
                        12,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                _mapFab(
                  Icons.add_rounded,
                  onTap: () =>
                      _mapController?.animateCamera(CameraUpdate.zoomIn()),
                ),
                const SizedBox(height: 10),
                _mapFab(
                  Icons.remove_rounded,
                  onTap: () =>
                      _mapController?.animateCamera(CameraUpdate.zoomOut()),
                ),
              ],
            ),
          ),

          // Center locate button (bottom center)
          Positioned(
            bottom: 90,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  _mapController?.animateCamera(
                    CameraUpdate.newLatLngZoom(
                      const LatLng(26.8206, 30.8025),
                      6,
                    ),
                  );
                },
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFF5B6BFF),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF5B6BFF).withOpacity(0.5),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.navigation_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
            ),
          ),

          // Selected parking card
          if (_selectedSpot != null)
            Positioned(
              bottom: 90,
              left: 16,
              right: 16,
              child: _buildSelectedCard(_selectedSpot!),
            ),

          // Bottom nav
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomNav(),
          ),
        ],
      ),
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
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: const Row(
                children: [
                  SizedBox(width: 14),
                  Icon(Icons.search, color: Color(0xFF8B90A8), size: 20),
                  SizedBox(width: 10),
                  Text(
                    'Search for parking...',
                    style: TextStyle(color: Color(0xFF8B90A8), fontSize: 14),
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
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                ),
              ],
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

  Widget _mapFab(IconData icon, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFF1A1D27),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF2A2D3E)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildSelectedCard(Map<String, dynamic> spot) {
    final bool isAvailable = spot['status'] == 'Available';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2132),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2A2D3E)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF222538),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.local_parking_rounded,
              color: Color(0xFF5B6BFF),
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                Text(
                  spot['address'],
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF8B90A8),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      spot['price'],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: (isAvailable
                                ? const Color(0xFF22C55E)
                                : const Color(0xFFEF4444))
                            .withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: (isAvailable
                                  ? const Color(0xFF22C55E)
                                  : const Color(0xFFEF4444))
                              .withOpacity(0.4),
                        ),
                      ),
                      child: Text(
                        spot['status'],
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isAvailable
                              ? const Color(0xFF22C55E)
                              : const Color(0xFFEF4444),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Book button
          ElevatedButton(
            onPressed: isAvailable ? () {} : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5B6BFF),
              disabledBackgroundColor: const Color(0xFF2A2D3E),
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Book',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
        ],
      ),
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
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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