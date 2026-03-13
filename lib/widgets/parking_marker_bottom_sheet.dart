// lib/screens/map/parking_marker_bottom_sheet.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../screens/parking/parking_detail_screen.dart';

class MapDetailPage extends StatefulWidget {
  const MapDetailPage({super.key});

  @override
  State<MapDetailPage> createState() => _MapDetailPageState();
}

class _MapDetailPageState extends State<MapDetailPage> {
  GoogleMapController? _mapController;
  int _selectedIndex = 2;

  static const CameraPosition _initialCamera = CameraPosition(
    target: LatLng(30.0444, 31.2357), // Cairo
    zoom: 7.5,
  );

  final Map<String, dynamic> _selectedParking = {
    'name': 'Cairo Festival City – Gate 2',
    'spots': 12,
    'distance': '350 m',
    'walk': '4 mins walk',
    'price': '20 EGP',
    'rating': 4.3,
    'reviews': 128,
    'tags': ['Indoor', 'Camera Monitored', '24/7 Access'],
  };

  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _buildMarkers();
  }

  Future<void> _buildMarkers() async {
    setState(() {
      _markers = {
        Marker(
          markerId: const MarkerId('main'),
          position: const LatLng(30.0444, 31.2357),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          infoWindow: const InfoWindow(title: 'Cairo Festival City – Gate 2'),
        ),
        Marker(
          markerId: const MarkerId('p2'),
          position: const LatLng(31.2001, 29.9187),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: const InfoWindow(title: 'Alexandria Parking'),
        ),
        Marker(
          markerId: const MarkerId('p3'),
          position: const LatLng(31.2653, 32.3019),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(title: 'Port Said Lot'),
        ),
        Marker(
          markerId: const MarkerId('p4'),
          position: const LatLng(30.5965, 32.2715),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
          infoWindow: const InfoWindow(title: 'Ismailia Parking'),
        ),
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: Stack(
        children: [
          // ── Google Map ──
          GoogleMap(
            initialCameraPosition: _initialCamera,
            markers: _markers,
            onMapCreated: (c) => _mapController = c,
            mapType: MapType.normal,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),

          // ── Search bar ──
          SafeArea(child: _buildSearchBar()),

          // ── Bottom sheet detail card ──
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildDetailSheet(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ── Search Bar ─────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1D27),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF2A2D3E)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10)],
              ),
              child: const Row(
                children: [
                  SizedBox(width: 14),
                  Icon(Icons.search, color: Color(0xFF8B90A8), size: 20),
                  SizedBox(width: 10),
                  Text('Search for parking...', style: TextStyle(color: Color(0xFF8B90A8), fontSize: 14)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 46, height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1D27),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF2A2D3E)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10)],
            ),
            child: const Icon(Icons.tune_rounded, color: Color(0xFF8B90A8), size: 20),
          ),
        ],
      ),
    );
  }

  // ── Detail Bottom Sheet ────────────────────────────────────
  Widget _buildDetailSheet() {
    final p = _selectedParking;
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A1D27),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 30, offset: Offset(0, -4))],
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF3A3D50),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Name
          Text(
            p['name'],
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          const SizedBox(height: 10),

          // Spots available
          Row(
            children: [
              Container(
                width: 10, height: 10,
                decoration: const BoxDecoration(color: Color(0xFF22C55E), shape: BoxShape.circle),
              ),
              const SizedBox(width: 7),
              Text(
                '${p['spots']} spots available',
                style: const TextStyle(fontSize: 13, color: Color(0xFF22C55E), fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Distance & walk
          Row(
            children: [
              const Icon(Icons.navigation_outlined, size: 15, color: Color(0xFF8B90A8)),
              const SizedBox(width: 5),
              Text(p['distance'], style: const TextStyle(fontSize: 13, color: Color(0xFF8B90A8))),
              const SizedBox(width: 16),
              const Icon(Icons.directions_walk_rounded, size: 15, color: Color(0xFF8B90A8)),
              const SizedBox(width: 5),
              Text(p['walk'], style: const TextStyle(fontSize: 13, color: Color(0xFF8B90A8))),
            ],
          ),
          const SizedBox(height: 14),

          // Price & rating
          Row(
            children: [
              Text(
                '${p['price']} / hour',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
              ),
              const Spacer(),
              const Icon(Icons.star_rounded, color: Color(0xFFFBBF24), size: 18),
              const SizedBox(width: 4),
              Text(
                '${p['rating']}',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
              ),
              const SizedBox(width: 4),
              Text(
                '(${p['reviews']} reviews)',
                style: const TextStyle(fontSize: 12, color: Color(0xFF8B90A8)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Feature tags
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: (p['tags'] as List<String>).map((tag) {
                return Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222538),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF2A2D3E)),
                  ),
                  child: Text(
                    tag,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFFCBCFE8)),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 18),

          // View Details button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B6BFF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              child: const Text('View Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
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

    return Container(
      padding: EdgeInsets.only(
        left: 10, right: 10, top: 10,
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
                color: isActive ? const Color(0xFF5B6BFF).withOpacity(0.15) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    items[index]['icon'] as IconData,
                    color: isActive ? const Color(0xFF7C8BFF) : const Color(0xFF8B90A8),
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    items[index]['label'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: isActive ? const Color(0xFF7C8BFF) : const Color(0xFF8B90A8),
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