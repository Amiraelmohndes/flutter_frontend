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

  // ══════════════════════════════════════════════
  //  Auth
  // ══════════════════════════════════════════════
  static const String register = '$apiV1/auth/register';
  static const String login    = '$apiV1/auth/login';
  static const String refresh  = '$apiV1/auth/refresh';

  // ══════════════════════════════════════════════
  //  Parkings
  // ══════════════════════════════════════════════
  static const String parkings      = '$apiV1/parkings';
  static const String parkingSearch = '$apiV1/parkings/search';

  static String parkingById(String id)          => '$apiV1/parkings/$id';
  static String parkingSlots(String id)          => '$apiV1/parkings/$id/slots';
  static String parkingSlotsAvailable(String id) => '$apiV1/parkings/$id/slots/available';

  // ══════════════════════════════════════════════
  //  Bookings
  // ══════════════════════════════════════════════
  static const String bookings      = '$apiV1/bookings';
  static const String activeBooking = '$apiV1/bookings/active';

  static String bookingById(String id)   => '$apiV1/bookings/$id';
  static String cancelBooking(String id) => '$apiV1/bookings/$id/cancel';
  static String extendBooking(String id) => '$apiV1/bookings/$id/extend';
  static String bookingQr(String id)     => '$apiV1/bookings/$id/qr';

  // ══════════════════════════════════════════════
  //  Users & Profile
  // ══════════════════════════════════════════════
  static const String profile         = '$apiV1/users/profile';
  static const String profileComplete = '$apiV1/users/profile/complete';
  static const String changePassword  = '$apiV1/users/change-password';

  // ══════════════════════════════════════════════
  //  Cars
  // ══════════════════════════════════════════════
  static const String cars = '$apiV1/users/cars';

  static String carById(String id)      => '$apiV1/users/cars/$id';
  static String carDefault(String id)   => '$apiV1/users/cars/$id/default';

  // ══════════════════════════════════════════════
  //  Payment Methods
  // ══════════════════════════════════════════════
  static const String paymentMethods = '$apiV1/users/payment-methods';

  static String paymentMethodById(String id)    => '$apiV1/users/payment-methods/$id';
  static String paymentMethodDefault(String id) => '$apiV1/users/payment-methods/$id/default';

  // ══════════════════════════════════════════════
  //  Favorites
  // ══════════════════════════════════════════════
  static const String favorites = '$apiV1/favorites';

  static String favoriteById(String parkingId)  => '$apiV1/favorites/$parkingId';
  static String favoriteCheck(String parkingId) => '$apiV1/favorites/$parkingId/check';

  // ══════════════════════════════════════════════
  //  Notifications
  // ══════════════════════════════════════════════
  static const String notifications            = '$apiV1/notifications';
  static const String notificationsUnreadCount = '$apiV1/notifications/unread-count';
  static const String notificationsReadAll     = '$apiV1/notifications/read-all';

  static String notificationRead(String id) => '$apiV1/notifications/$id/read';
  static String notificationById(String id) => '$apiV1/notifications/$id';

  // ══════════════════════════════════════════════
  //  Support
  // ══════════════════════════════════════════════
  static const String supportTickets = '$apiV1/support/tickets';

  static String supportTicketById(String id) => '$apiV1/support/tickets/$id';

  // ══════════════════════════════════════════════
  //  Admin
  // ══════════════════════════════════════════════
  static const String adminDashboard = '$apiV1/admin/dashboard';
  static const String adminBookings  = '$apiV1/admin/bookings';
  static const String adminUsers     = '$apiV1/admin/users';
  static const String adminAlerts    = '$apiV1/admin/alerts';
  static const String adminVehicleLogs = '$apiV1/admin/vehicles/logs';
  static const String adminAllParkings = '$apiV1/admin/parkings';

  static String adminUserById(String id)        => '$apiV1/admin/users/$id';
  static String adminAlertById(String id)       => '$apiV1/admin/alerts/$id';
  static String adminAlertAcknowledge(String id) => '$apiV1/admin/alerts/$id/acknowledge';
  static String adminAlertResolve(String id)    => '$apiV1/admin/alerts/$id/resolve';
  static String adminGateControl(String parkingId) => '$apiV1/admin/gates/$parkingId/control';
  static String adminParkingSlots(String parkingId) => '$apiV1/admin/parkings/$parkingId/slots';

  // ══════════════════════════════════════════════
  //  IoT / Hardware
  // ══════════════════════════════════════════════
  static const String iotPlateDetect = '$apiV1/iot/plate-detect';
  static const String iotFireAlert   = '$apiV1/iot/fire-alert';
  static const String iotSlotUpdate  = '$apiV1/iot/slot-update';
  static const String iotGateControl = '$apiV1/iot/gate-control';
}