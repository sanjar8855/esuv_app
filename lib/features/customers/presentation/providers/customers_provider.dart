import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/models/customer.dart';
import '../../data/repositories/customer_repository.dart';

final customerRepositoryProvider = Provider<CustomerRepository>((ref) {
  return CustomerRepository(ref.watch(apiClientProvider));
});

// Customers list provider
final customersProvider =
    StateNotifierProvider<CustomersNotifier, AsyncValue<List<Customer>>>(
  (ref) => CustomersNotifier(ref.watch(customerRepositoryProvider)),
);

class CustomersNotifier extends StateNotifier<AsyncValue<List<Customer>>> {
  final CustomerRepository _repository;
  String _searchQuery = '';

  CustomersNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadCustomers();
  }

  Future<void> loadCustomers() async {
    state = const AsyncValue.loading();
    try {
      final customers = await _repository.getCustomers(search: _searchQuery);
      state = AsyncValue.data(customers);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> search(String query) async {
    _searchQuery = query;
    await loadCustomers();
  }

  Future<void> refresh() async {
    await loadCustomers();
  }
}

// Single customer detail provider
final customerDetailProvider =
    FutureProvider.autoDispose.family<Customer, int>((ref, id) async {
  final repository = ref.watch(customerRepositoryProvider);
  return await repository.getCustomerDetail(id);
});
