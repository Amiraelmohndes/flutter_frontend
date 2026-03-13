// lib/screens/onboarding/onboarding_screens.dart
import 'package:flutter/material.dart';
import '../auth/start_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Smarter Parking, Better Journeys",
      "description":
          "Parkify helps you find the right spot faster, guides you with real-time directions, and makes your parking experience effortless from start to finish.",
      "image": "assets/images/parking1.png",
    },
    {
      "title": "Seamless Parking, Every Time",
      "description":
          "Parkify makes paying for parking quick, secure, and completely hassle-free. Enjoy cashless payments, instant confirmations, and a smooth experience wherever you go.",
      "image": "assets/images/parking2.png",
    },
    {
      "title": "Find the Best Spot in Seconds",
      "description":
          "Parkify guides you with real-time navigation to the nearest available parking spot, helping you save time, fuel, and effort every day.",
      "image": "assets/images/parking3.png",
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            // ── Page content ──
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return _OnboardingPage(
                    image: _onboardingData[index]['image']!,
                    title: _onboardingData[index]['title']!,
                    description: _onboardingData[index]['description']!,
                  );
                },
              ),
            ),

            // ── Get Started (آخر صفحة فقط) ──
            if (_currentIndex == _onboardingData.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const StartScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2C78C1),
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Get Started",
                          style: TextStyle(color: Colors.white, fontSize: 18)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 24),
                    ],
                  ),
                ),
              )
            else
              const SizedBox(height: 56),

            const SizedBox(height: 20),

            // ── Dots ──
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _onboardingData.length,
                (index) => _buildDot(index),
              ),
            ),

            const SizedBox(height: 30),

          ],
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 8),
      height: 10,
      width: _currentIndex == index ? 25 : 10,
      decoration: BoxDecoration(
        color: _currentIndex == index
            ? const Color(0xFF2C78C1)
            : Colors.grey[600],
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final String image, title, description;
  const _OnboardingPage({
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ── Image — ارتفاع ثابت مناسب ──
          Image.asset(
            image,
            height: screenHeight * 0.42, // 42% من الشاشة بدل 60%
            fit: BoxFit.contain,
          ),

          const SizedBox(height: 32),

          // ── Title ──
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),

          const SizedBox(height: 16),

          // ── Description — كاملة مش متقطعة ──
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}