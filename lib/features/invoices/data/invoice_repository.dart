import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/models/invoice.dart';

class InvoiceRepository {
  final ApiClient _apiClient;

  InvoiceRepository(this._apiClient);

  Future<List<Invoice>> getInvoices({
    int page = 1,
    int limit = 20,
    String? search,
    String? status,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.invoices,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (search != null && search.isNotEmpty) 'search': search,
        if (status != null) 'status': status,
      },
    );

    if (response.data['data'] is List) {
      return (response.data['data'] as List)
          .map((e) => Invoice.fromJson(e))
          .toList();
    }

    return [];
  }

  Future<Invoice> getInvoiceDetail(int id) async {
    final response = await _apiClient.get(ApiEndpoints.invoiceDetail(id));
    return Invoice.fromJson(response.data);
  }

  Future<Invoice> generateInvoice(int customerId, Map<String, dynamic> data) async {
    final response = await _apiClient.post(
      ApiEndpoints.generateInvoice(customerId),
      data: data,
    );
    return Invoice.fromJson(response.data);
  }
}
