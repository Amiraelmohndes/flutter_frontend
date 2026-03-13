// lib/screens/payment/receipt_screen.dart
import 'package:flutter/material.dart';

class EReceiptPage extends StatelessWidget {
  const EReceiptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1117),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    _buildReceiptCard(),
                  ],
                ),
              ),
            ),
            _buildShareButton(context),
          ],
        ),
      ),
    );
  }

  // ── App Bar ────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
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
              child: const Icon(Icons.close_rounded, color: Colors.white, size: 18),
            ),
          ),
          const SizedBox(width: 14),
          const Text(
            'E-Receipt',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // ── Receipt Card ───────────────────────────────────────────
  Widget _buildReceiptCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E2132),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF2A2D3E)),
      ),
      child: Column(
        children: [
          // Top section — P icon + Total Paid
          Container(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF2A2D3E))),
            ),
            child: Column(
              children: [
                // P parking icon
                Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A3A8F),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Center(
                    child: Text(
                      'P',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Total Paid',
                  style: TextStyle(fontSize: 14, color: Color(0xFF8B90A8), fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                const Text(
                  '25 EGP',
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white),
                ),
                const SizedBox(height: 14),
                // Payment success badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF22C55E).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF22C55E).withOpacity(0.35)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.check_circle_rounded, color: Color(0xFF22C55E), size: 16),
                      SizedBox(width: 7),
                      Text(
                        'Payment Successful',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF22C55E)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Dashed divider with circles
          _buildDashedDivider(),

          // Receipt details
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: Column(
              children: [
                _receiptRow('Car', 'Toyota Fortuner SUV'),
                _receiptRow('Car Number Plate', 'GR 456-EGI04'),
                _receiptRow('Car Parking Field', 'Cairo Festival City'),
                const SizedBox(height: 8),
                _divider(),
                const SizedBox(height: 8),
                _receiptRow('Arriving Time', '07:00 AM'),
                _receiptRow('Exit Time', '08:00 AM'),
                _receiptRow('Slot', 'A05 (1st Floor)'),
                const SizedBox(height: 8),
                _divider(),
                const SizedBox(height: 8),
                _receiptRow('Amount', '20 EGP'),
                _receiptRow('Total Hours', '01:00'),
                _receiptRow('Fees', '5 EGP'),
                const SizedBox(height: 12),
                _divider(),
                const SizedBox(height: 12),
                // Total row — highlighted
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                    Text('25 EGP', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF5B6BFF))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Dashed divider with side notches ──────────────────────
  Widget _buildDashedDivider() {
    return SizedBox(
      height: 30,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Left notch
          Positioned(
            left: -1,
            child: Container(
              width: 22, height: 22,
              decoration: BoxDecoration(
                color: const Color(0xFF0F1117),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF2A2D3E)),
              ),
            ),
          ),
          // Right notch
          Positioned(
            right: -1,
            child: Container(
              width: 22, height: 22,
              decoration: BoxDecoration(
                color: const Color(0xFF0F1117),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF2A2D3E)),
              ),
            ),
          ),
          // Dashed line
          CustomPaint(
            painter: _DashPainter(),
            child: const SizedBox(width: double.infinity, height: 1),
          ),
        ],
      ),
    );
  }

  Widget _receiptRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF8B90A8))),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => const Divider(color: Color(0xFF2A2D3E), height: 1);

  // ── Share Button ───────────────────────────────────────────
  Widget _buildShareButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(context).padding.bottom + 16),
      decoration: const BoxDecoration(
        color: Color(0xFF0F1117),
        border: Border(top: BorderSide(color: Color(0xFF1E2132))),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.share_rounded, size: 20),
          label: const Text('Share Receipt', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5B6BFF),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
        ),
      ),
    );
  }
}

// ── Dashed line painter ────────────────────────────────────
class _DashPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2A2D3E)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const dashWidth = 8.0;
    const dashSpace = 5.0;
    double startX = 14;

    while (startX < size.width - 14) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}