import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/models/payment.dart';

class PaymentRepository {
  final ApiClient _apiClient;

  PaymentRepository(this._apiClient);

  Future<List<Payment>> getPayments({
    int page = 1,
    int limit = 20,
    String? search,
    String? status,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.payments,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (search != null && search.isNotEmpty) 'search': search,
        if (status != null) 'status': status,
      },
    );

    if (response.data['data'] is List) {
      return (response.data['data'] as List)
          .map((e) => Payment.fromJson(e))
          .toList();
    }

    return [];
  }

  Future<Payment> getPaymentDetail(int id) async {
    final response = await _apiClient.get(ApiEndpoints.paymentDetail(id));
    return Payment.fromJson(response.data);
  }

  Future<Payment> createPayment(Map<String, dynamic> data) async {
    final response = await _apiClient.post(
      ApiEndpoints.payments,
      data: data,
    );
    return Payment.fromJson(response.data);
  }

  Future<Payment> confirmPayment(int id) async {
    final response = await _apiClient.post(
      ApiEndpoints.confirmPayment(id),
    );
    return Payment.fromJson(response.data);
  }

  Future<void> cancelPayment(int id) async {
    await _apiClient.post(ApiEndpoints.cancelPayment(id));
  }
}
