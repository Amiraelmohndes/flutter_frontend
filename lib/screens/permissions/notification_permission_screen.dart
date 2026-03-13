// lib/screens/permissions/notification_permission_screen.dart
import 'package:flutter/material.dart';
import '../auth/biometric_screen.dart';
import '../home/home_screen.dart';
import 'package:local_auth/local_auth.dart';

class NotificationPermissionScreen extends StatelessWidget {
  const NotificationPermissionScreen({super.key});

  // ── بعد الـ Notifications → شوف لو الجهاز بيدعم بصمة
  Future<void> _continue(BuildContext context) async {
    try {
      final auth = LocalAuthentication();
      final canAuth     = await auth.canCheckBiometrics;
      final isSupported = await auth.isDeviceSupported();

      if (!context.mounted) return;

      if (canAuth && isSupported) {
        // ── الجهاز بيدعم بصمة → روح BiometricScreen
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const BiometricScreen()),
          (route) => false,
        );
      } else {
        // ── مش بيدعم → روح HomeScreen مباشرة
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        );
      }
    } catch (_) {
      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
          (route) => false,
        );
      }
    }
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
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // ── Bell icon ──
                  Container(
                    width: 90, height: 90,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C78C1).withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.notifications_active_outlined,
                        color: Color(0xFF2C78C1), size: 46),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Enable Notifications',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Stay updated with parking reminders, booking confirmations, and real-time alerts.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.grey, fontSize: 14, height: 1.5),
                  ),

                  const SizedBox(height: 30),

                  // ── Allow ──
                  ElevatedButton(
                    onPressed: () => _continue(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2C78C1),
                      minimumSize: const Size(double.infinity, 54),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Allow Notifications',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // ── Not Now ──
                  TextButton(
                    onPressed: () => _continue(context),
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