// lib/screens/permissions/location_permission_screen.dart
import 'package:flutter/material.dart';
import 'notification_permission_screen.dart';

class LocationPermissionScreen extends StatelessWidget {
  const LocationPermissionScreen({super.key});

  void _next(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NotificationPermissionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(24),
              ),
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Enable Location\nServices',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    'To show nearby parking spots and navigate you easily, please enable location access.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.grey, fontSize: 14, height: 1.5),
                  ),

                  const SizedBox(height: 32),

                  // ── Illustration ──
                  Container(
                    width: 130, height: 130,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C78C1).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.location_on_outlined,
                        color: Color(0xFF2C78C1), size: 64),
                  ),

                  const SizedBox(height: 36),

                  // ── Allow ──
                  ElevatedButton(
                    onPressed: () => _next(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2C78C1),
                      minimumSize: const Size(double.infinity, 54),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Allow Location',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // ── Not Now ──
                  TextButton(
                    onPressed: () => _next(context),
                    child: const Text(
                      'Not Now',
                      style: TextStyle(
                          color: Color(0xFF2C78C1), fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}