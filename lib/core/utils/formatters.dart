import 'package:intl/intl.dart';
import '../../config/constants.dart';

class Formatters {
  // Format number with thousand separators
  static String number(num value) {
    final formatter = NumberFormat('#,###', 'uz');
    return formatter.format(value);
  }

  // Format currency (UZS)
  static String currency(num value, {bool showSymbol = true}) {
    final formatted = number(value);
    return showSymbol ? '$formatted UZS' : formatted;
  }

  // Format date
  static String date(DateTime date, {String? format}) {
    final formatter = DateFormat(format ?? AppConstants.dateFormat);
    return formatter.format(date);
  }

  // Format datetime
  static String dateTime(DateTime dateTime, {String? format}) {
    final formatter = DateFormat(format ?? AppConstants.dateTimeFormat);
    return formatter.format(dateTime);
  }

  // Format time
  static String time(DateTime time, {String? format}) {
    final formatter = DateFormat(format ?? AppConstants.timeFormat);
    return formatter.format(time);
  }

  // Format phone number (Uzbekistan)
  static String phone(String phone) {
    // Remove all non-numeric characters
    final cleaned = phone.replaceAll(RegExp(r'\D'), '');

    // Format: +998 XX XXX XX XX
    if (cleaned.length == 12 && cleaned.startsWith('998')) {
      return '+${cleaned.substring(0, 3)} ${cleaned.substring(3, 5)} ${cleaned.substring(5, 8)} ${cleaned.substring(8, 10)} ${cleaned.substring(10)}';
    }

    // Format: 9X XXX XX XX
    if (cleaned.length == 9) {
      return '${cleaned.substring(0, 2)} ${cleaned.substring(2, 5)} ${cleaned.substring(5, 7)} ${cleaned.substring(7)}';
    }

    return phone; // Return as is if doesn't match pattern
  }

  // Format account number
  static String accountNumber(String account) {
    // Format: XXXX-XXXX-XXXX
    if (account.length >= 12) {
      return '${account.substring(0, 4)}-${account.substring(4, 8)}-${account.substring(8, 12)}';
    }
    return account;
  }

  // Format meter reading
  static String meterReading(num reading, {int decimals = 2}) {
    return reading.toStringAsFixed(decimals);
  }

  // Relative time (e.g., "2 hours ago")
  static String relativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Hozirgina';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} daqiqa oldin';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} soat oldin';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} kun oldin';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()} hafta oldin';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()} oy oldin';
    } else {
      return '${(difference.inDays / 365).floor()} yil oldin';
    }
  }
}
