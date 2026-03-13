// lib/screens/auth/start_screen.dart
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'create_account_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              const Text(
                "Let's you in",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 50),

              // ── Google ──
              _SocialButton(
                onPressed: () {},
                icon: Image.asset('assets/images/google_icon.png',
                    width: 24, height: 24),
                label: "Continue With Google",
              ),

              const SizedBox(height: 15),

              // ── Facebook ──
              _SocialButton(
                onPressed: () {},
                icon: Image.asset('assets/images/facebook_icon.png',
                    width: 24, height: 24),
                label: "Continue With Facebook",
              ),

              const SizedBox(height: 15),

              // ── Apple ──
              _SocialButton(
                onPressed: () {},
                icon: Image.asset('assets/images/apple_icon.png',
                    width: 24, height: 24),
                label: "Continue With Apple",
              ),

              const SizedBox(height: 40),

              // ── Divider ──
              Row(
                children: const [
                  Expanded(
                      child: Divider(color: Color(0xFF2E2E2E), thickness: 1)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Text("or",
                        style: TextStyle(color: Colors.grey, fontSize: 16)),
                  ),
                  Expanded(
                      child: Divider(color: Color(0xFF2E2E2E), thickness: 1)),
                ],
              ),

              const SizedBox(height: 40),

              // ── Create Account ──
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateAccountScreen()),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2C78C1),
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text(
                  "Create Account",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
              ),

              const SizedBox(height: 30),

              // ── Login link ──
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? ",
                      style: TextStyle(color: Colors.grey, fontSize: 15)),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    ),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 0),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(
                          color: Color(0xFF2C78C1),
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget icon;
  final String label;

  const _SocialButton({
    required this.onPressed,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 60),
        side: const BorderSide(color: Color(0xFF2E2E2E)),
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 12),
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}