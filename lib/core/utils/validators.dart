import '../../config/constants.dart';

class Validators {
  // Email validation
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email kiriting';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'To\'g\'ri email kiriting';
    }

    return null;
  }

  // Phone validation (Uzbekistan format)
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Telefon raqam kiriting';
    }

    final phoneRegex = RegExp(r'^[\+]?[0-9]{9,13}$');

    if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'[\s\-\(\)]'), ''))) {
      return 'To\'g\'ri telefon raqam kiriting';
    }

    return null;
  }

  // Password validation
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Parol kiriting';
    }

    if (value.length < AppConstants.minPasswordLength) {
      return 'Parol kamida ${AppConstants.minPasswordLength} ta belgidan iborat bo\'lishi kerak';
    }

    if (value.length > AppConstants.maxPasswordLength) {
      return 'Parol ${AppConstants.maxPasswordLength} ta belgidan oshmasligi kerak';
    }

    return null;
  }

  // Required field validation
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Bu maydon'} to\'ldirilishi shart';
    }
    return null;
  }

  // Number validation
  static String? number(String? value, [String? fieldName]) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Raqam'} kiriting';
    }

    if (double.tryParse(value) == null) {
      return 'Faqat raqam kiriting';
    }

    return null;
  }

  // Positive number validation
  static String? positiveNumber(String? value, [String? fieldName]) {
    final numberError = number(value, fieldName);
    if (numberError != null) return numberError;

    if (double.parse(value!) <= 0) {
      return '${fieldName ?? 'Raqam'} musbat bo\'lishi kerak';
    }

    return null;
  }

  // Min length validation
  static String? minLength(String? value, int min, [String? fieldName]) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Bu maydon'} to\'ldirilishi shart';
    }

    if (value.length < min) {
      return '${fieldName ?? 'Bu maydon'} kamida $min ta belgidan iborat bo\'lishi kerak';
    }

    return null;
  }

  // Max length validation
  static String? maxLength(String? value, int max, [String? fieldName]) {
    if (value != null && value.length > max) {
      return '${fieldName ?? 'Bu maydon'} $max ta belgidan oshmasligi kerak';
    }

    return null;
  }
}
