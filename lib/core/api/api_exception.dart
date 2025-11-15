class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });

  @override
  String toString() => message;

  factory ApiException.fromDioError(dynamic error) {
    if (error.response != null) {
      final response = error.response;
      final statusCode = response?.statusCode;
      final data = response?.data;

      String message = 'Kutilmagan xatolik yuz berdi';

      if (data is Map<String, dynamic>) {
        message = data['message'] ?? data['error'] ?? message;
      } else if (data is String) {
        message = data;
      }

      switch (statusCode) {
        case 400:
          message = data['message'] ?? 'Noto\'g\'ri so\'rov';
          break;
        case 401:
          message = 'Avtorizatsiya xatosi. Qaytadan kiring';
          break;
        case 403:
          message = 'Ruxsat yo\'q';
          break;
        case 404:
          message = 'Ma\'lumot topilmadi';
          break;
        case 422:
          message = _parseValidationErrors(data);
          break;
        case 500:
          message = 'Server xatosi';
          break;
        case 503:
          message = 'Server vaqtincha ishlamayapti';
          break;
      }

      return ApiException(
        message: message,
        statusCode: statusCode,
        data: data,
      );
    } else {
      // Network error
      return ApiException(
        message: 'Internetga ulanishda xatolik. Qaytadan urinib ko\'ring',
      );
    }
  }

  static String _parseValidationErrors(dynamic data) {
    if (data is Map<String, dynamic> && data['errors'] != null) {
      final errors = data['errors'] as Map<String, dynamic>;
      final errorMessages = <String>[];

      errors.forEach((key, value) {
        if (value is List) {
          errorMessages.addAll(value.map((e) => e.toString()));
        } else {
          errorMessages.add(value.toString());
        }
      });

      return errorMessages.join('\n');
    }

    return data['message'] ?? 'Validatsiya xatosi';
  }
}
