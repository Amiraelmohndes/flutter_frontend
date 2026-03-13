// lib/screens/auth/login_screen.dart
import 'package:flutter/material.dart';
import 'create_account_screen.dart';
import 'forget_password.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController    = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _keepMeLoggedIn    = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ─── Validation ───────────────────────────────────────────
  String? _validateInputs() {
    final email    = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty)    return 'Please enter your email';
    if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email))
      return 'Please enter a valid email';
    if (password.isEmpty) return 'Please enter your password';
    if (password.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  // ─── Login ────────────────────────────────────────────────
  Future<void> _handleLogin() async {
    FocusScope.of(context).unfocus();

    final validationError = _validateInputs();
    if (validationError != null) {
      setState(() => _errorMessage = validationError);
      return;
    }

    setState(() => _errorMessage = null);

    final authService = Provider.of<AuthService>(context, listen: false);
    final error = await authService.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    if (!mounted) return;

    if (error != null) {
      // ── يعرض الـ error من الـ backend (email not found / wrong password …)
      setState(() => _errorMessage = error);
    } else {
      // ── نجح → روح HomeScreen وامسح كل الـ stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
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
                    const SizedBox(height: 20),

                    const Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // ── Email ──
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      enabled: !isLoading,
                      style: const TextStyle(color: Colors.white),
                      onChanged: (_) => setState(() => _errorMessage = null),
                      decoration: _inputDecoration('Enter email address'),
                    ),

                    const SizedBox(height: 16),

                    // ── Password ──
                    TextField(
                      controller: _passwordController,
                      obscureText: !_isPasswordVisible,
                      enabled: !isLoading,
                      style: const TextStyle(color: Colors.white),
                      onChanged:   (_) => setState(() => _errorMessage = null),
                      onSubmitted: (_) => _handleLogin(),
                      decoration: _inputDecoration('Enter password').copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.grey,
                          ),
                          onPressed: () => setState(
                              () => _isPasswordVisible = !_isPasswordVisible),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ── Error banner ──
                    if (_errorMessage != null) ...[
                      _ErrorBanner(message: _errorMessage!),
                      const SizedBox(height: 8),
                    ],

                    // ── Forgot password ──
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: isLoading ? null : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const ForgetPasswordScreen()),
                          );
                        },
                        child: const Text(
                          "Forget Password?",
                          style: TextStyle(color: Color(0xFF2C78C1), fontSize: 14),
                        ),
                      ),
                    ),

                    // ── Keep me logged in ──
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1.2,
                          child: Checkbox(
                            value: _keepMeLoggedIn,
                            onChanged: isLoading
                                ? null
                                : (v) => setState(() => _keepMeLoggedIn = v ?? false),
                            fillColor: MaterialStateProperty.resolveWith((s) =>
                                s.contains(MaterialState.selected)
                                    ? const Color(0xFF2C78C1)
                                    : const Color(0xFF2E2E2E)),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                        const Text("Keep me logged in",
                            style: TextStyle(color: Colors.white, fontSize: 15)),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // ── Login button ──
                    ElevatedButton(
                      onPressed: isLoading ? null : _handleLogin,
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
                          : const Text("Login",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600)),
                    ),

                    const SizedBox(height: 32),

                    // ── Divider ──
                    _orDivider(),

                    const SizedBox(height: 28),

                    // ── Social buttons ──
                    _socialRow(isLoading),

                    const SizedBox(height: 24),

                    // ── Sign Up link ──
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account? ",
                            style: TextStyle(color: Colors.grey, fontSize: 15)),
                        TextButton(
                          onPressed: isLoading
                              ? null
                              : () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const CreateAccountScreen()),
                                  ),
                          style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                          child: const Text("Sign Up",
                              style: TextStyle(
                                  color: Color(0xFF2C78C1),
                                  fontSize: 15,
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

  // ── helpers ──
  InputDecoration _inputDecoration(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF2E2E2E),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2C78C1), width: 2)),
      );

  Widget _orDivider() => Row(
        children: const [
          Expanded(child: Divider(color: Color(0xFF2E2E2E), thickness: 1)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Text("or", style: TextStyle(color: Colors.grey, fontSize: 16)),
          ),
          Expanded(child: Divider(color: Color(0xFF2E2E2E), thickness: 1)),
        ],
      );

  Widget _socialRow(bool isLoading) => Row(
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
      );
}

// ── Error Banner ──────────────────────────────────────────
class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                  style: const TextStyle(color: Colors.red, fontSize: 13))),
        ],
      ),
    );
  }
}

// ── Social Button ─────────────────────────────────────────
class _SocialButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;
  const _SocialButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return InkWell(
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
}