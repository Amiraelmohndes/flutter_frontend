// lib/screens/profile/edit_profile_screen.dart
import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _firstNameCtrl    = TextEditingController();
  final _lastNameCtrl     = TextEditingController();
  final _phoneCtrl        = TextEditingController();
  final _addressCtrl      = TextEditingController();
  final _emailCtrl        = TextEditingController();
  final _currentPassCtrl  = TextEditingController();
  final _newPassCtrl      = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew     = true;

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _emailCtrl.dispose();
    _currentPassCtrl.dispose();
    _newPassCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    _buildAvatar(),
                    const SizedBox(height: 28),
                    _buildField(controller: _firstNameCtrl,   hint: 'Enter new first name'),
                    _buildField(controller: _lastNameCtrl,    hint: 'Enter new last name'),
                    _buildField(controller: _phoneCtrl,       hint: 'Enter new phone number',  keyboardType: TextInputType.phone),
                    _buildField(controller: _addressCtrl,     hint: 'Enter new home address'),
                    _buildField(controller: _emailCtrl,       hint: 'Enter new email',          keyboardType: TextInputType.emailAddress),
                    _buildPasswordField(
                      controller: _currentPassCtrl,
                      hint: 'Enter your current password',
                      obscure: _obscureCurrent,
                      onToggle: () => setState(() => _obscureCurrent = !_obscureCurrent),
                    ),
                    _buildPasswordField(
                      controller: _newPassCtrl,
                      hint: 'Enter your new password',
                      obscure: _obscureNew,
                      onToggle: () => setState(() => _obscureNew = !_obscureNew),
                    ),
                    const SizedBox(height: 28),
                    _buildSaveButton(),
                    const SizedBox(height: 14),
                    _buildCancelButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── App Bar ────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1D27),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF2A2D3E)),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 16),
            ),
          ),
          const SizedBox(width: 14),
          const Text(
            'Edit your profile',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // ── Avatar ─────────────────────────────────────────────────
  Widget _buildAvatar() {
    return Center(
      child: Stack(
        children: [
          Container(
            width: 100, height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFF2A2D3E),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF3A3D50), width: 2),
            ),
            child: const Icon(Icons.person_rounded, color: Color(0xFF8B90A8), size: 52),
          ),
          Positioned(
            bottom: 2, right: 2,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: 30, height: 30,
                decoration: BoxDecoration(
                  color: const Color(0xFF5B6BFF),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF0F1117), width: 2),
                ),
                child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Text Field ─────────────────────────────────────────────
  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 14, color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 14, color: Color(0xFF8B90A8)),
          filled: true,
          fillColor: const Color(0xFF1E2132),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2A2D3E)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2A2D3E)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF5B6BFF), width: 1.5),
          ),
        ),
      ),
    );
  }

  // ── Password Field ─────────────────────────────────────────
  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: const TextStyle(fontSize: 14, color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 14, color: Color(0xFF8B90A8)),
          filled: true,
          fillColor: const Color(0xFF1E2132),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          suffixIcon: GestureDetector(
            onTap: onToggle,
            child: Icon(
              obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              color: const Color(0xFF8B90A8), size: 20,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2A2D3E)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2A2D3E)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF5B6BFF), width: 1.5),
          ),
        ),
      ),
    );
  }

  // ── Save Button ────────────────────────────────────────────
  Widget _buildSaveButton() {
    return SizedBox(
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
        child: const Text('Save Change', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      ),
    );
  }

  // ── Cancel Button ──────────────────────────────────────────
  Widget _buildCancelButton() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: const Text(
        'Cancel',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF8B90A8)),
      ),
    );
  }
}