# Parkify - Flutter App

Smart Parking Management System - Flutter Frontend

## Prerequisites

1. **Flutter SDK** (3.19+): https://docs.flutter.dev/get-started/install/windows
2. **Python 3.11+** for the backend
3. **Android Studio** (for emulator) or **Chrome** (for web testing)

## Quick Start (Windows)

### Step 1: Start the Backend

```cmd
cd backend_folder
pip install fastapi uvicorn[standard] python-jose[cryptography] passlib[bcrypt] pydantic pydantic-settings loguru httpx python-dotenv websockets
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Verify at: http://localhost:8000/docs

### Step 2: Setup Flutter App

```cmd
cd parkify_app
flutter pub get
```

### Step 3: Configure API URL

Edit `lib/core/api_config.dart`:

- **Android Emulator**: Use `http://10.0.2.2:8000` (default)
- **Windows Desktop**: Use `http://localhost:8000`
- **Chrome Web**: Use `http://localhost:8000`
- **Physical Device**: Use your PC's local IP (e.g., `http://192.168.1.100:8000`)

### Step 4: Run the App

```cmd
# For Chrome (easiest, no emulator needed)
flutter run -d chrome

# For Windows desktop
flutter run -d windows

# For Android emulator
flutter run -d emulator-5554
```

## Demo Accounts

| Role  | Email               | Password |
|-------|---------------------|----------|
| Admin | admin@parkify.com   | admin123 |
| User  | user@parkify.com    | user123  |

## Features

- **Login / Register** with JWT authentication
- **Home Dashboard** with active booking, stats, parking list
- **Parking List** with sorting (name, price, rating, availability)
- **Parking Detail** with real-time slot grid (color-coded)
- **Booking Flow** - tap available slot → select duration → confirm
- **My Bookings** - view history, cancel active bookings
- **Admin Dashboard** - stats, all bookings, all users (admin only)
- **Profile** with sign-out

## Project Structure

```
lib/
├── main.dart                  # App entry point
├── core/
│   ├── api_client.dart        # HTTP client with auth headers
│   ├── api_config.dart        # API endpoint URLs
│   └── theme.dart             # App theme & colors
├── models/
│   └── models.dart            # All data models
├── services/
│   ├── auth_service.dart      # Auth state & API
│   ├── parking_service.dart   # Parking data & API
│   └── booking_service.dart   # Booking data & API
└── screens/
    ├── auth/
    │   ├── login_screen.dart
    │   └── register_screen.dart
    ├── home/
    │   ├── home_screen.dart       # Bottom nav shell
    │   ├── dashboard_tab.dart     # Home tab
    │   └── profile_tab.dart
    ├── parking/
    │   ├── parkings_screen.dart       # List all parkings
    │   └── parking_detail_screen.dart # Slots + booking
    ├── bookings/
    │   └── bookings_screen.dart
    └── admin/
        └── admin_screen.dart
```

## Troubleshooting

**Connection refused / timeout:**
- Make sure the backend is running on port 8000
- Check the API URL in `api_config.dart` matches your setup
- For Android emulator, use `10.0.2.2` not `localhost`

**CORS errors (web):**
- The backend already has CORS configured for `*`

**flutter pub get fails:**
- Run `flutter doctor` to check your setup
- Try `flutter clean` then `flutter pub get`
