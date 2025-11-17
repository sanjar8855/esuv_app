import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/models/customer.dart';

class CustomerRepository {
  final ApiClient _apiClient;

  CustomerRepository(this._apiClient);

  Future<List<Customer>> getCustomers({
    int page = 1,
    int limit = 20,
    String? search,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.customers,
      queryParameters: {
        'page': page,
        'per_page': limit,
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );

    if (response.data['data'] is List) {
      return (response.data['data'] as List)
          .map((e) => Customer.fromJson(e))
          .toList();
    }

    return [];
  }

  Future<Customer> getCustomerDetail(int id) async {
    final response = await _apiClient.get(ApiEndpoints.customerDetail(id));
    return Customer.fromJson(response.data);
  }

  Future<Customer> createCustomer(Map<String, dynamic> data) async {
    final response = await _apiClient.post(
      ApiEndpoints.customers,
      data: data,
    );
    return Customer.fromJson(response.data);
  }

  Future<Customer> updateCustomer(int id, Map<String, dynamic> data) async {
    final response = await _apiClient.put(
      ApiEndpoints.customerUpdate(id),
      data: data,
    );
    return Customer.fromJson(response.data);
  }

  Future<void> deleteCustomer(int id) async {
    await _apiClient.delete(ApiEndpoints.customerDelete(id));
  }
}
