class ApiEndpoints {
  // Base
  static const String base = '/api';

  // Auth
  static const String login = '$base/auth/login';
  static const String logout = '$base/auth/logout';
  static const String me = '$base/auth/user';
  static const String forgotPassword = '$base/auth/forgot-password';
  static const String resetPassword = '$base/auth/reset-password';

  // Customers
  static const String customers = '$base/customers';
  static String customerDetail(int id) => '$base/customers/$id';
  static String customerUpdate(int id) => '$base/customers/$id';
  static String customerDelete(int id) => '$base/customers/$id';

  // Payments
  static const String payments = '$base/payments';
  static String paymentDetail(int id) => '$base/payments/$id';
  static String confirmPayment(int id) => '$base/payments/$id/confirm';
  static String cancelPayment(int id) => '$base/payments/$id/cancel';

  // Invoices
  static const String invoices = '$base/invoices';
  static String invoiceDetail(int id) => '$base/invoices/$id';
  static String generateInvoice(int customerId) =>
      '$base/customers/$customerId/invoices/generate';

  // Water Meters
  static const String waterMeters = '$base/water-meters';
  static String waterMeterDetail(int id) => '$base/water-meters/$id';
  static String waterMeterReadings(int id) => '$base/water-meters/$id/readings';
  static String addReading(int id) => '$base/water-meters/$id/readings';

  // Dashboard
  static const String dashboardStats = '$base/dashboard/stats';
  static const String recentPayments = '$base/dashboard/recent-payments';

  // Reports
  static const String reports = '$base/reports';
  static const String paymentReport = '$base/reports/payments';
  static const String customerReport = '$base/reports/customers';

  // Settings
  static const String settings = '$base/settings';
  static const String tariffs = '$base/settings/tariffs';

  // Notifications
  static const String notifications = '$base/notifications';
  static String markNotificationRead(int id) =>
      '$base/notifications/$id/read';
}
