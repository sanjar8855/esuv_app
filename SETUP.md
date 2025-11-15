# eSuv Admin - Flutter Setup Guide

## Project Overview

This is a comprehensive Flutter application for eSuv water management administration. The app is built using:
- **Flutter 3.16+**
- **Dart 3.0+**
- **Riverpod** for state management
- **Freezed** for immutable data models
- **GoRouter** for navigation
- **Dio** for HTTP requests

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── app.dart                       # Root widget
├── config/                        # Configuration files
│   ├── constants.dart
│   ├── theme.dart
│   ├── routes.dart
│   ├── router.dart
│   └── env.dart
├── core/                          # Core functionality
│   ├── api/                       # API client & endpoints
│   ├── utils/                     # Utilities & helpers
│   ├── services/                  # Services (storage, etc.)
│   └── models/                    # Data models
├── features/                      # Feature modules
│   ├── auth/                      # Authentication
│   ├── dashboard/                 # Dashboard
│   ├── customers/                 # Customer management
│   ├── payments/                  # Payment processing
│   ├── invoices/                  # Invoicing
│   ├── water_meters/              # Water meter management
│   └── settings/                  # Settings
└── shared/                        # Shared widgets
    ├── widgets/
    └── providers/
```

## Getting Started

### Prerequisites

1. Install Flutter SDK (3.16 or higher)
   ```bash
   flutter doctor
   ```

2. Ensure you have a code editor (VS Code, Android Studio, etc.)

### Installation

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Generate code (Freezed & JSON serialization):**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

   Or watch for changes:
   ```bash
   flutter pub run build_runner watch --delete-conflicting-outputs
   ```

### Running the App

1. **Development mode:**
   ```bash
   flutter run
   ```

2. **Run on specific device:**
   ```bash
   flutter devices
   flutter run -d <device_id>
   ```

3. **With custom base URL:**
   ```bash
   flutter run --dart-define=BASE_URL=https://your-api.com/api
   ```

## Features Implemented

### ✅ Core Infrastructure
- [x] Project structure setup
- [x] Theme configuration (Material Design 3)
- [x] API client with Dio
- [x] Storage service (Secure & SharedPreferences)
- [x] Error handling
- [x] Utilities (validators, formatters, extensions)

### ✅ Data Models
- [x] User
- [x] Customer
- [x] Payment
- [x] Invoice
- [x] Water Meter
- [x] Dashboard Stats

### ✅ Features
- [x] Authentication (Login)
- [x] Dashboard with statistics
- [x] Customers list
- [x] Shared widgets library
- [x] Navigation with GoRouter

### 🔄 Pending Implementation
- [ ] Customer detail screen
- [ ] Add/Edit customer screens
- [ ] Payments module screens
- [ ] Invoice management
- [ ] Water meter readings
- [ ] Camera integration for meter photos
- [ ] Settings screen
- [ ] Profile management
- [ ] Push notifications (Firebase)
- [ ] Reports generation
- [ ] Offline mode (Hive/Drift)

## API Integration

The app expects a Laravel REST API with the following endpoints:

### Authentication
- `POST /api/auth/login` - Login
- `POST /api/auth/logout` - Logout
- `GET /api/auth/user` - Get current user

### Customers
- `GET /api/customers` - List customers
- `GET /api/customers/:id` - Get customer detail
- `POST /api/customers` - Create customer
- `PUT /api/customers/:id` - Update customer
- `DELETE /api/customers/:id` - Delete customer

### Dashboard
- `GET /api/dashboard/stats` - Get dashboard statistics

### Payments
- `GET /api/payments` - List payments
- `POST /api/payments` - Create payment
- `POST /api/payments/:id/confirm` - Confirm payment

See `lib/core/api/api_endpoints.dart` for complete endpoint list.

## Environment Configuration

Create a `.env` file or use `--dart-define` flags:

```bash
BASE_URL=https://esuv.uz/api
FIREBASE_API_KEY=your_firebase_key
GOOGLE_MAPS_API_KEY=your_maps_key
IS_PRODUCTION=false
```

## Code Generation

After modifying any files with `@freezed` or `@JsonSerializable` annotations:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Building for Production

### Android

1. **Generate keystore:**
   ```bash
   keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```

2. **Build APK:**
   ```bash
   flutter build apk --release
   ```

3. **Build App Bundle:**
   ```bash
   flutter build appbundle --release
   ```

### iOS

```bash
flutter build ios --release
flutter build ipa --release
```

## Testing

Run tests:
```bash
flutter test
```

## Troubleshooting

### Code generation issues
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Dependency conflicts
```bash
flutter pub upgrade --major-versions
```

### Clear build cache
```bash
flutter clean
flutter pub get
```

## Next Steps

1. Run `flutter pub get` to install dependencies
2. Run `flutter pub run build_runner build` to generate code
3. Configure API base URL in `lib/config/env.dart`
4. Test login functionality with your backend
5. Continue implementing pending features

## Development Roadmap

See the main roadmap document for the complete 12-week development timeline.

## Support

For issues or questions, refer to the main project documentation or contact the development team.
