// lib/screens/booking/timer_screen.dart
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class ParkingTimerScreen extends StatefulWidget {
  const ParkingTimerScreen({super.key});

  @override
  State<ParkingTimerScreen> createState() => _ParkingTimerScreenState();
}

class _ParkingTimerScreenState extends State<ParkingTimerScreen>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  int _secondsElapsed = 30 * 60; // 30 minutes elapsed
  late AnimationController _pulseController;

  // Demo parking info
  final String name = 'Amra Elmorindes';
  final String vehiclePlate = 'GR 456-EFGH';
  final String parkingLocation = 'Cairo Festival City';
  final String parkingSlot = 'A05 (1st Floor)';
  final String arriveTime = '07:00 AM';
  final String exitTime = '08:00 AM';
  final String date = '';
  final String totalPayment = '';

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _secondsElapsed++;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  String _formatTime(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    _buildTimerWidget(),
                    const SizedBox(height: 32),
                    _buildInfoGrid(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            _buildBottomButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
          const SizedBox(width: 16),
          const Text(
            'Parking Timer',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerWidget() {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer dashed ring
          CustomPaint(
            size: const Size(240, 240),
            painter: _DashedCirclePainter(
              progress: (_secondsElapsed % 3600) / 3600,
            ),
          ),
          // Inner dark circle
          Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF0D1525),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1565C0).withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
          ),
          // Car icon
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Transform.scale(
                scale: 1.0 + _pulseController.value * 0.03,
                child: child,
              );
            },
            child: const Icon(
              Icons.directions_car,
              color: Color(0xFFFFC107),
              size: 80,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerDisplay() {
    return Column(
      children: [
        Text(
          _formatTime(_secondsElapsed),
          style: const TextStyle(
            color: Color(0xFF29B6F6),
            fontSize: 42,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Remaining parking time',
          style: TextStyle(
            color: Color(0xFF546E7A),
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoGrid() {
    return Column(
      children: [
        // Timer display above info
        Column(
          children: [
            Text(
              _formatTime(_secondsElapsed),
              style: const TextStyle(
                color: Color(0xFF29B6F6),
                fontSize: 42,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Remaining parking time',
              style: TextStyle(
                color: Color(0xFF546E7A),
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        // Divider
        Container(
          height: 1,
          color: const Color(0xFF1A2035),
        ),
        const SizedBox(height: 20),
        // Info rows
        _buildInfoRow('Name:', name, 'Vehicle Number Plate:', vehiclePlate),
        const SizedBox(height: 16),
        _buildInfoRow(
            'Parking:', parkingLocation, 'Parking Slot:', parkingSlot),
        const SizedBox(height: 16),
        _buildInfoRow('Arrive Time:', arriveTime, 'Exit Time:', exitTime),
        const SizedBox(height: 16),
        _buildInfoRow('Date:', date, 'Total Payment:', totalPayment),
      ],
    );
  }

  Widget _buildInfoRow(
      String label1, String value1, String label2, String value2) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildInfoCell(label1, value1)),
        const SizedBox(width: 16),
        Expanded(child: _buildInfoCell(label2, value2)),
      ],
    );
  }

  Widget _buildInfoCell(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF546E7A),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomButtons() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                _timer.cancel();
                // Handle stop action
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Stop',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {},
            child: const Text(
              'Extend',
              style: TextStyle(
                color: Color(0xFF29B6F6),
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for the dashed/dotted progress circle
class _DashedCirclePainter extends CustomPainter {
  final double progress;

  _DashedCirclePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    const dashCount = 60;
    const dashAngle = 2 * pi / dashCount;
    const gapFraction = 0.35;

    for (int i = 0; i < dashCount; i++) {
      final angle = -pi / 2 + i * dashAngle;
      final isActive = i / dashCount <= progress;

      final paint = Paint()
        ..color = isActive
            ? const Color(0xFF1565C0)
            : const Color(0xFF1A2035)
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      final startAngle = angle + dashAngle * gapFraction / 2;
      final sweepAngle = dashAngle * (1 - gapFraction);

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }

    // Draw the active dot indicator
    final dotAngle = -pi / 2 + progress * 2 * pi;
    final dotX = center.dx + radius * cos(dotAngle);
    final dotY = center.dy + radius * sin(dotAngle);
    canvas.drawCircle(
      Offset(dotX, dotY),
      6,
      Paint()..color = const Color(0xFF29B6F6),
    );
  }

  @override
  bool shouldRepaint(_DashedCirclePainter oldDelegate) =>
      oldDelegate.progress != progress;
}