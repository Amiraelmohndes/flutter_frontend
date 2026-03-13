// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'services/auth_service.dart';
import 'services/parking_service.dart';
import 'services/booking_service.dart';
import 'screens/auth/start_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/onboarding/onboarding_screens.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  final authService = AuthService();
  await authService.loadToken();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => authService),
        ChangeNotifierProvider(create: (_) => ParkingService()),
        ChangeNotifierProvider(create: (_) => BookingService()),
      ],
      child: const ParkifyApp(),
    ),
  );
}

class ParkifyApp extends StatelessWidget {
  const ParkifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parkify',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const OnboardingScreen(), // يبدأ دايماً من الـ Onboarding
    );
  }
}