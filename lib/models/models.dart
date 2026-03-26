// lib/models/models.dart

// ══════════════════════════════════════════════
//  Auth
// ══════════════════════════════════════════════
class User {
  final String id;
  final String email;
  final String name;
  final String role;

  User({required this.id, required this.email, required this.name, required this.role});

  bool get isAdmin => role == 'admin';

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id']?.toString() ?? '',
        email: json['email'] ?? '',
        name: json['name'] ?? '',
        role: json['role'] ?? 'user',
      );

  Map<String, dynamic> toJson() => {'id': id, 'email': email, 'name': name, 'role': role};
}

class TokenResponse {
  final String accessToken;
  final String refreshToken;
  final User user;

  TokenResponse({required this.accessToken, required this.refreshToken, required this.user});

  factory TokenResponse.fromJson(Map<String, dynamic> json) => TokenResponse(
        accessToken: json['access_token'] ?? json['token'] ?? '',
        refreshToken: json['refresh_token'] ?? '',
        user: User.fromJson(json['user'] ?? {}),
      );
}

// ══════════════════════════════════════════════
//  Location
// ══════════════════════════════════════════════
class Location {
  final double latitude;
  final double longitude;
  final String? address;

  Location({required this.latitude, required this.longitude, this.address});

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        latitude: (json['latitude'] ?? 0.0).toDouble(),
        longitude: (json['longitude'] ?? 0.0).toDouble(),
        address: json['address'],
      );
}

// ══════════════════════════════════════════════
//  Parking
// ══════════════════════════════════════════════
class Parking {
  final String id;
  final String name;
  final String address;
  final Location location;
  final int totalSlots;
  final int availableSlots;
  final double pricePerHour;
  final double? distanceKm;
  final String? imageUrl;
  final bool isOpen;

  Parking({
    required this.id,
    required this.name,
    required this.address,
    required this.location,
    required this.totalSlots,
    required this.availableSlots,
    required this.pricePerHour,
    this.distanceKm,
    this.imageUrl,
    this.isOpen = true,
  });

  factory Parking.fromJson(Map<String, dynamic> json) => Parking(
        id: json['id']?.toString() ?? '',
        name: json['name'] ?? '',
        address: json['address'] ?? '',
        location: json['location'] != null
            ? Location.fromJson(json['location'])
            : Location(latitude: 0, longitude: 0),
        totalSlots: json['total_slots'] ?? 0,
        availableSlots: json['available_slots'] ?? 0,
        pricePerHour: (json['price_per_hour'] ?? 0.0).toDouble(),
        distanceKm: json['distance_km'] != null ? (json['distance_km']).toDouble() : null,
        imageUrl: json['image_url'],
        isOpen: json['is_open'] ?? true,
      );
}

class ParkingSlot {
  final String id;
  final String parkingId;
  final String slotNumber;
  final String status;
  final String? type;

  ParkingSlot({
    required this.id,
    required this.parkingId,
    required this.slotNumber,
    required this.status,
    this.type,
  });

  bool get isAvailable => status == 'available';

  factory ParkingSlot.fromJson(Map<String, dynamic> json) => ParkingSlot(
        id: json['id']?.toString() ?? '',
        parkingId: json['parking_id']?.toString() ?? '',
        slotNumber: json['slot_number']?.toString() ?? '',
        status: json['status'] ?? 'available',
        type: json['type'],
      );
}

// ══════════════════════════════════════════════
//  Booking
// ══════════════════════════════════════════════
class Booking {
  final String id;
  final String parkingId;
  final String parkingName;
  final String parkingAddress;
  final String slotId;
  final String slotNumber;
  final String floor;
  final String vehiclePlate;
  final String startTime;
  final String endTime;
  final double totalAmount;
  final String currency;
  final String status;
  final String paymentMethod;
  final String? paymentStatus;

  Booking({
    required this.id,
    required this.parkingId,
    required this.parkingName,
    required this.parkingAddress,
    required this.slotId,
    required this.slotNumber,
    required this.floor,
    required this.vehiclePlate,
    required this.startTime,
    required this.endTime,
    required this.totalAmount,
    required this.currency,
    required this.status,
    required this.paymentMethod,
    this.paymentStatus,
  });

  bool get isActive => status == 'active' || status == 'confirmed';
  bool get isCancellable => status == 'pending' || status == 'active' || status == 'confirmed';
  double get totalPrice => totalAmount;

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
        id: json['id']?.toString() ?? '',
        parkingId: json['parking_id']?.toString() ?? '',
        parkingName: json['parking_name'] ?? '',
        parkingAddress: json['parking_address'] ?? json['address'] ?? '',
        slotId: json['slot_id']?.toString() ?? '',
        slotNumber: json['slot_number']?.toString() ?? '',
        floor: json['floor']?.toString() ?? json['parking_floor']?.toString() ?? '1',
        vehiclePlate: json['vehicle_plate'] ?? '',
        startTime: json['start_time']?.toString() ?? '',
        endTime: json['end_time']?.toString() ?? '',
        totalAmount: (json['total_amount'] ?? json['total_price'] ?? 0.0).toDouble(),
        currency: json['currency'] ?? 'EGP',
        status: json['status'] ?? 'pending',
        paymentMethod: json['payment_method'] ?? 'card',
        paymentStatus: json['payment_status'],
      );
}

class ActiveBooking {
  final String id;
  final String parkingName;
  final String parkingAddress;
  final String slotNumber;
  final String vehiclePlate;
  final DateTime startTime;
  final DateTime endTime;
  final double totalPrice;
  final String status;

  ActiveBooking({
    required this.id,
    required this.parkingName,
    required this.parkingAddress,
    required this.slotNumber,
    required this.vehiclePlate,
    required this.startTime,
    required this.endTime,
    required this.totalPrice,
    required this.status,
  });

  Duration get remainingTime => endTime.difference(DateTime.now());
  bool get isExpired => DateTime.now().isAfter(endTime);

  factory ActiveBooking.fromJson(Map<String, dynamic> json) => ActiveBooking(
        id: json['id']?.toString() ?? '',
        parkingName: json['parking_name'] ?? '',
        parkingAddress: json['parking_address'] ?? '',
        slotNumber: json['slot_number']?.toString() ?? '',
        vehiclePlate: json['vehicle_plate'] ?? '',
        startTime: DateTime.tryParse(json['start_time'] ?? '') ?? DateTime.now(),
        endTime: DateTime.tryParse(json['end_time'] ?? '') ?? DateTime.now(),
        totalPrice: (json['total_price'] ?? json['total_amount'] ?? 0.0).toDouble(),
        status: json['status'] ?? 'active',
      );
}

// ══════════════════════════════════════════════
//  Car
// ══════════════════════════════════════════════
class Car {
  final String id;
  final String plate;
  final String make;
  final String model;
  final String color;
  final int year;
  bool isDefault;

  Car({
    required this.id,
    required this.plate,
    required this.make,
    required this.model,
    required this.color,
    required this.year,
    this.isDefault = false,
  });

  factory Car.fromJson(Map<String, dynamic> json) => Car(
        id: json['id']?.toString() ?? '',
        plate: json['plate'] ?? json['vehicle_plate'] ?? '',
        make: json['make'] ?? '',
        model: json['model'] ?? '',
        color: json['color'] ?? '',
        year: json['year'] ?? 0,
        isDefault: json['is_default'] ?? false,
      );
}

// ══════════════════════════════════════════════
//  UserProfile
// ══════════════════════════════════════════════
class UserProfile {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? avatarUrl;
  final String? address;
  final String role;
  final bool isVerified;

  UserProfile({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.avatarUrl,
    this.address,
    required this.role,
    this.isVerified = false,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        id: json['id']?.toString() ?? '',
        email: json['email'] ?? '',
        name: json['name'] ?? '',
        phone: json['phone'],
        avatarUrl: json['avatar_url'],
        address: json['address'],
        role: json['role'] ?? 'user',
        isVerified: json['is_verified'] ?? false,
      );
}

// ══════════════════════════════════════════════
//  PaymentMethod
// ══════════════════════════════════════════════
class PaymentMethod {
  final String id;
  final String type;
  final String details;
  bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    required this.details,
    this.isDefault = false,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) => PaymentMethod(
        id: json['id']?.toString() ?? '',
        type: json['type'] ?? '',
        details: json['details'] ?? json['last4'] ?? '',
        isDefault: json['is_default'] ?? false,
      );
}

// ══════════════════════════════════════════════
//  AppNotification
// ══════════════════════════════════════════════
class AppNotification {
  final String id;
  final String title;
  final String message;
  final String type;
  bool isRead;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.isRead,
    required this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) => AppNotification(
        id: json['id']?.toString() ?? '',
        title: json['title'] ?? '',
        message: json['message'] ?? json['body'] ?? '',
        type: json['type'] ?? 'general',
        isRead: json['is_read'] ?? json['read'] ?? false,
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );

  AppNotification copyWith({bool? isRead}) => AppNotification(
        id: id,
        title: title,
        message: message,
        type: type,
        isRead: isRead ?? this.isRead,
        createdAt: createdAt,
      );
}

// ══════════════════════════════════════════════
//  SupportTicket
// ══════════════════════════════════════════════
class SupportTicket {
  final String id;
  final String subject;
  final String message;
  final String category;
  final String status;
  final DateTime createdAt;

  SupportTicket({
    required this.id,
    required this.subject,
    required this.message,
    required this.category,
    required this.status,
    required this.createdAt,
  });

  bool get isOpen => status == 'open' || status == 'in_progress';

  factory SupportTicket.fromJson(Map<String, dynamic> json) => SupportTicket(
        id: json['id']?.toString() ?? '',
        subject: json['subject'] ?? '',
        message: json['message'] ?? json['description'] ?? '',
        category: json['category'] ?? 'general',
        status: json['status'] ?? 'open',
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

// ══════════════════════════════════════════════
//  Admin
// ══════════════════════════════════════════════
class DashboardStats {
  final int totalUsers;
  final int totalParkings;
  final int totalBookings;
  final int activeBookings;
  final double totalRevenue;

  DashboardStats({
    required this.totalUsers,
    required this.totalParkings,
    required this.totalBookings,
    required this.activeBookings,
    required this.totalRevenue,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) => DashboardStats(
        totalUsers: json['total_users'] ?? 0,
        totalParkings: json['total_parkings'] ?? 0,
        totalBookings: json['total_bookings'] ?? 0,
        activeBookings: json['active_bookings'] ?? 0,
        totalRevenue: (json['total_revenue'] ?? 0.0).toDouble(),
      );
}