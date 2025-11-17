class ApiEndpoints {
  // Base
  static const String base = '/api';

  // Auth
  static const String login = '$base/login';
  static const String logout = '$base/logout';
  static const String me = '$base/user';
  static const String forgotPassword = '$base/forgot-password';
  static const String resetPassword = '$base/reset-password';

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

  // Meter Readings
  static const String meterReadings = '$base/meter-readings';
  static String meterReadingDetail(int id) => '$base/meter-readings/$id';
  static String confirmMeterReading(int id) => '$base/meter-readings/$id/confirm';

  // Dashboard & Reports
  static const String dashboardStats = '$base/reports/dashboard-stats';
  static const String dailyPayments = '$base/reports/daily-payments';
  static const String customerDebts = '$base/reports/customer-debts';

  // Settings
  static const String tariffs = '$base/tariffs';
  static const String cities = '$base/cities';
  static const String regions = '$base/regions';
  static const String neighborhoods = '$base/neighborhoods';
  static const String streets = '$base/streets';

  // Notifications
  static const String notifications = '$base/notifications';
  static String markNotificationRead(int id) =>
      '$base/notifications/$id/read';

  // File Upload
  static const String upload = '$base/upload';
}
