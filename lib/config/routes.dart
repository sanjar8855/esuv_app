class AppRoutes {
  // Auth routes
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';

  // Main routes
  static const String dashboard = '/';
  static const String customers = '/customers';
  static const String customerDetail = '/customers/:id';
  static const String addCustomer = '/customers/add';
  static const String editCustomer = '/customers/:id/edit';

  static const String payments = '/payments';
  static const String addPayment = '/payments/add';
  static const String paymentDetail = '/payments/:id';

  static const String invoices = '/invoices';
  static const String addInvoice = '/invoices/add';
  static const String invoiceDetail = '/invoices/:id';

  static const String waterMeters = '/water-meters';
  static const String addReading = '/water-meters/:id/reading';

  static const String settings = '/settings';
  static const String profile = '/profile';
  static const String notifications = '/notifications';
}
