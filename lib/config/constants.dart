class AppConstants {
  static const String appName = 'eSuv Admin';
  static const String appVersion = '1.0.0';

  // Storage keys
  static const String keyToken = 'auth_token';
  static const String keyUser = 'user_data';
  static const String keyRememberMe = 'remember_me';

  // API Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Image
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const double imageQuality = 0.85;

  // Date formats
  static const String dateFormat = 'dd.MM.yyyy';
  static const String dateTimeFormat = 'dd.MM.yyyy HH:mm';
  static const String timeFormat = 'HH:mm';

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
}
