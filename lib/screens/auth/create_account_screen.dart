// lib/screens/auth/create_account_screen.dart
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../profile/complete_profile_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _nameController            = TextEditingController();
  final _emailController           = TextEditingController();
  final _passwordController        = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordVisible        = false;
  bool _isConfirmPasswordVisible = false;
  bool _agreeToTerms = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _validateInputs() {
    final name            = _nameController.text.trim();
    final email           = _emailController.text.trim();
    final password        = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (name.isEmpty)    return 'Please enter your name';
    if (email.isEmpty)   return 'Please enter your email';
    if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email))
      return 'Please enter a valid email';
    if (password.isEmpty)       return 'Please enter a password';
    if (password.length < 6)    return 'Password must be at least 6 characters';
    if (confirmPassword.isEmpty) return 'Please confirm your password';
    if (password != confirmPassword) return 'Passwords do not match';
    if (!_agreeToTerms) return 'Please agree to Terms & Conditions';
    return null;
  }

  Future<void> _handleRegister() async {
    FocusScope.of(context).unfocus();

    final validationError = _validateInputs();
    if (validationError != null) {
      setState(() => _errorMessage = validationError);
      return;
    }

    setState(() => _errorMessage = null);

    final authService = Provider.of<AuthService>(context, listen: false);
    final error = await authService.register(
      _emailController.text.trim(),
      _nameController.text.trim(),
      _passwordController.text,
    );

    if (!mounted) return;

    if (error != null) {
      // ── يعرض error من الباك اند (email already exists …)
      setState(() => _errorMessage = error);
    } else {
      // ── نجح التسجيل → روح Complete Profile وامسح الـ stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const CompleteProfileScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthService>(
      builder: (context, authService, _) {
        final isLoading = authService.isLoading;

        return Scaffold(
          backgroundColor: const Color(0xFF121212),
          appBar: AppBar(
            backgroundColor: const Color(0xFF121212),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: isLoading ? null : () => Navigator.pop(context),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 30),

                    const Text(
                      "Create your\nAccount",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 40),

                    _buildTextField(
                      controller: _nameController,
                      hintText: "Enter your full name",
                      enabled: !isLoading,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      controller: _emailController,
                      hintText: "Enter email address",
                      keyboardType: TextInputType.emailAddress,
                      enabled: !isLoading,
                    ),
                    const SizedBox(height: 16),
                    _buildPasswordField(
                      controller: _passwordController,
                      hintText: "Create password",
                      isVisible: _isPasswordVisible,
                      enabled: !isLoading,
                      onToggle: () => setState(
                          () => _isPasswordVisible = !_isPasswordVisible),
                    ),
                    const SizedBox(height: 16),
                    _buildPasswordField(
                      controller: _confirmPasswordController,
                      hintText: "Re-enter password",
                      isVisible: _isConfirmPasswordVisible,
                      enabled: !isLoading,
                      onToggle: () => setState(() =>
                          _isConfirmPasswordVisible =
                              !_isConfirmPasswordVisible),
                    ),
                    const SizedBox(height: 16),

                    // ── Error banner ──
                    if (_errorMessage != null) ...[
                      _ErrorBanner(message: _errorMessage!),
                      const SizedBox(height: 8),
                    ],

                    // ── Terms ──
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1.2,
                          child: Checkbox(
                            value: _agreeToTerms,
                            onChanged: isLoading
                                ? null
                                : (v) => setState(() {
                                      _agreeToTerms = v ?? false;
                                      _errorMessage = null;
                                    }),
                            fillColor:
                                MaterialStateProperty.resolveWith((s) =>
                                    s.contains(MaterialState.selected)
                                        ? const Color(0xFF2C78C1)
                                        : const Color(0xFF2E2E2E)),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                        Expanded(
                          child: RichText(
                            text: const TextSpan(
                              text: "I agree to the ",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 15),
                              children: [
                                TextSpan(
                                  text: "Terms & Conditions",
                                  style: TextStyle(
                                    color: Color(0xFF2C78C1),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ── Sign Up button ──
                    ElevatedButton(
                      onPressed: isLoading ? null : _handleRegister,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2C78C1),
                        disabledBackgroundColor:
                            const Color(0xFF2C78C1).withOpacity(0.6),
                        minimumSize: const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: isLoading
                          ? const SizedBox(
                              height: 22, width: 22,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2.5))
                          : const Text("Sign Up",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600)),
                    ),

                    const SizedBox(height: 28),

                    // ── Divider ──
                    Row(
                      children: const [
                        Expanded(
                            child:
                                Divider(color: Color(0xFF2E2E2E), thickness: 1)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: Text("or",
                              style: TextStyle(
                                  color: Colors.grey, fontSize: 16)),
                        ),
                        Expanded(
                            child:
                                Divider(color: Color(0xFF2E2E2E), thickness: 1)),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // ── Social ──
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _SocialButton(
                          onTap: isLoading ? null : () {},
                          child: Image.asset('assets/images/facebook_icon.png', width: 28, height: 28),
                        ),
                        const SizedBox(width: 15),
                        _SocialButton(
                          onTap: isLoading ? null : () {},
                          child: Image.asset('assets/images/google_icon.png', width: 28, height: 28),
                        ),
                        const SizedBox(width: 15),
                        _SocialButton(
                          onTap: isLoading ? null : () {},
                          child: Image.asset('assets/images/apple_icon.png', width: 28, height: 28),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // ── Login link ──
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account? ",
                            style:
                                TextStyle(color: Colors.grey, fontSize: 14)),
                        TextButton(
                          onPressed: isLoading
                              ? null
                              : () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => const LoginScreen()),
                                  ),
                          style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                          child: const Text("Login Now",
                              style: TextStyle(
                                  color: Color(0xFF2C78C1),
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    bool enabled = true,
  }) =>
      TextField(
        controller: controller,
        keyboardType: keyboardType,
        enabled: enabled,
        style: const TextStyle(color: Colors.white),
        onChanged: (_) => setState(() => _errorMessage = null),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFF2E2E2E),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: Color(0xFF2C78C1), width: 2)),
        ),
      );

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    required bool isVisible,
    required VoidCallback onToggle,
    bool enabled = true,
  }) =>
      TextField(
        controller: controller,
        obscureText: !isVisible,
        enabled: enabled,
        style: const TextStyle(color: Colors.white),
        onChanged: (_) => setState(() => _errorMessage = null),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFF2E2E2E),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          suffixIcon: IconButton(
            icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off,
                color: Colors.grey),
            onPressed: onToggle,
          ),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: Color(0xFF2C78C1), width: 2)),
        ),
      );
}

class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.red.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 18),
            const SizedBox(width: 8),
            Expanded(
                child: Text(message,
                    style:
                        const TextStyle(color: Colors.red, fontSize: 13))),
          ],
        ),
      );
}

class _SocialButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;
  const _SocialButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 56, height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF2E2E2E)),
          ),
          child: Center(child: child),
        ),
      );
}