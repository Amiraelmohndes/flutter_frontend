// lib/screens/auth/biometric_screen.dart
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import '../home/home_screen.dart';

class BiometricScreen extends StatefulWidget {
  const BiometricScreen({super.key});

  @override
  State<BiometricScreen> createState() => _BiometricScreenState();
}

class _BiometricScreenState extends State<BiometricScreen> {
  final LocalAuthentication _auth = LocalAuthentication();
  bool _isLoading = false;
  String? _errorMessage;

  // ── يتحقق من الدعم ويبدأ الـ authentication تلقائياً ──────
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _tryBiometric());
  }

  Future<void> _tryBiometric() async {
    setState(() { _isLoading = true; _errorMessage = null; });

    try {
      final bool canAuth = await _auth.canCheckBiometrics;
      final bool isSupported = await _auth.isDeviceSupported();

      if (!canAuth || !isSupported) {
        // ── الجهاز لا يدعم بصمة → روح HomeScreen مباشرة
        if (mounted) _goHome();
        return;
      }

      final bool didAuth = await _auth.authenticate(
        localizedReason: 'Use your fingerprint to continue',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (!mounted) return;

      if (didAuth) {
        _goHome();
      } else {
        setState(() => _errorMessage = 'Authentication failed. Try again.');
      }
    } catch (e) {
      if (mounted) {
        // أي خطأ غير متوقع → نكمّل للـ Home
        _goHome();
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _goHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── Icon ──
                Container(
                  width: 120, height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: const Color(0xFF2C78C1).withOpacity(0.4),
                        width: 2),
                  ),
                  child: _isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(36),
                          child: CircularProgressIndicator(
                              color: Color(0xFF2C78C1), strokeWidth: 2.5),
                        )
                      : const Icon(Icons.fingerprint,
                          color: Color(0xFF2C78C1), size: 60),
                ),

                const SizedBox(height: 32),

                const Text(
                  'Fingerprint Login',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Place your finger on the sensor\nto verify your identity',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.grey, fontSize: 15, height: 1.5),
                ),

                const SizedBox(height: 28),

                // ── Error ──
                if (_errorMessage != null) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border:
                          Border.all(color: Colors.red.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline,
                            color: Colors.red, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(_errorMessage!,
                                style: const TextStyle(
                                    color: Colors.red, fontSize: 13))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // ── Try again button ──
                if (!_isLoading) ...[
                  ElevatedButton.icon(
                    onPressed: _tryBiometric,
                    icon: const Icon(Icons.fingerprint),
                    label: const Text('Try Again',
                        style: TextStyle(fontSize: 16)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2C78C1),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 54),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 0,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Skip → Home ──
                  TextButton(
                    onPressed: _goHome,
                    child: const Text(
                      'Skip for now',
                      style: TextStyle(
                          color: Color(0xFF2C78C1), fontSize: 15),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}