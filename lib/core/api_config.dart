// lib/core/api_config.dart
class ApiConfig {
  // ── اختار الـ baseUrl المناسب لبيئتك ──────────────────────────
  //
  // Android Emulator → 10.0.2.2
  // iOS Simulator    → localhost أو 127.0.0.1
  // Real device      → IP الـ WiFi بتاعك (مثال: 192.168.1.100)
  // Windows/Web      → localhost

  static const String baseUrl = 'http://10.0.2.2:8000';
  // static const String baseUrl = 'http://localhost:8000';
  // static const String baseUrl = 'http://192.168.1.XXX:8000';

  static const String apiV1 = '$baseUrl/api/v1';

  // ── Auth ───────────────────────────────────────────────────────
  static const String register             = '$apiV1/auth/register';
  static const String login                = '$apiV1/auth/login';
  static const String refresh              = '$apiV1/auth/refresh';
  static const String forgotPasswordEmail  = '$apiV1/auth/forgot-password/email';
  static const String forgotPasswordPhone  = '$apiV1/auth/forgot-password/phone';
  static const String verifyCode           = '$apiV1/auth/verify-code';
  static const String resendCode           = '$apiV1/auth/resend-code';
  static const String resetPassword        = '$apiV1/auth/reset-password';

  // ── Parkings ───────────────────────────────────────────────────
  static const String parkings       = '$apiV1/parkings';
  static const String parkingSearch  = '$apiV1/parkings/search';

  static String parkingById(String id)          => '$apiV1/parkings/$id';
  static String parkingSlots(String id)          => '$apiV1/parkings/$id/slots';
  static String parkingSlotsAvailable(String id) => '$apiV1/parkings/$id/slots/available';

  // ── Bookings ───────────────────────────────────────────────────
  static const String bookings      = '$apiV1/bookings';
  static const String activeBooking = '$apiV1/bookings/active';

  static String bookingById(String id)    => '$apiV1/bookings/$id';
  static String cancelBooking(String id)  => '$apiV1/bookings/$id/cancel';

  // ── Admin ──────────────────────────────────────────────────────
  static const String adminDashboard = '$apiV1/admin/dashboard';
  static const String adminBookings  = '$apiV1/admin/bookings';
  static const String adminUsers     = '$apiV1/admin/users';

  static String adminGateControl(String parkingId) =>
      '$apiV1/admin/gates/$parkingId/control';
}