# eSuv Admin - Mobile Application

A comprehensive Flutter mobile application for water management administration (Suv korxonasi).

## 📱 Overview

eSuv Admin is a cross-platform mobile application built with Flutter for managing water distribution, customer billing, payments, and water meter readings. The app provides a complete administration interface for water utility workers.

## ✨ Features

- **Authentication** - Secure login with JWT tokens
- **Dashboard** - Real-time statistics and insights
- **Customer Management** - Complete CRUD operations for customers
- **Payment Processing** - Accept and track payments
- **Invoice Management** - Generate and manage invoices
- **Water Meters** - Track meter readings with photo capture
- **Reports** - Generate comprehensive reports
- **Offline Mode** - Work offline and sync later
- **Push Notifications** - Real-time updates via Firebase
- **Multi-language** - Uzbek language support

## 🛠 Technology Stack

- **Framework:** Flutter 3.16+
- **Language:** Dart 3.0+
- **State Management:** Riverpod 2.4+
- **HTTP Client:** Dio 5.4+
- **Local Storage:** SharedPreferences + FlutterSecureStorage
- **Navigation:** GoRouter 12.0+
- **UI:** Material Design 3
- **Code Generation:** Freezed + json_serializable

## 📦 Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd esuv_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Generate code:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## 📖 Documentation

- [Setup Guide](SETUP.md) - Detailed setup and configuration
- [API Documentation](docs/api.md) - API endpoints and integration
- [Architecture](docs/architecture.md) - App architecture and patterns

## 🏗 Project Structure

```
lib/
├── main.dart              # App entry point
├── app.dart               # Root widget
├── config/                # Configuration
├── core/                  # Core functionality
│   ├── api/              # API client
│   ├── models/           # Data models
│   ├── services/         # Services
│   └── utils/            # Utilities
├── features/             # Feature modules
│   ├── auth/            # Authentication
│   ├── dashboard/       # Dashboard
│   ├── customers/       # Customers
│   ├── payments/        # Payments
│   └── ...
└── shared/              # Shared widgets
```

## 🚀 Quick Start

For water utility workers (Suv korxonasi xodimlari):

1. Launch the app
2. Login with your credentials
3. Access dashboard for daily statistics
4. Manage customers and payments
5. Record meter readings with camera
6. Generate reports as needed

## 🔧 Development

### Prerequisites
- Flutter SDK 3.16+
- Dart 3.0+
- Android Studio / VS Code
- iOS development tools (for iOS builds)

### Commands

```bash
# Install dependencies
flutter pub get

# Generate code
flutter pub run build_runner build

# Run tests
flutter test

# Build release APK
flutter build apk --release

# Build release iOS
flutter build ios --release
```

## 📱 Supported Platforms

- ✅ Android (API 21+)
- ✅ iOS (iOS 12+)

## 🤝 Contributing

1. Create a feature branch
2. Make your changes
3. Run tests
4. Submit a pull request

## 📄 License

This project is proprietary software for eSuv water management.

## 👥 Team

Developed for Suv korxonasi water utility administration.

## 📞 Support

For support and questions, contact the development team.
