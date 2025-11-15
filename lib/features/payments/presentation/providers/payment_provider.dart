import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/models/payment.dart';
import '../../data/repositories/payment_repository.dart';

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepository(ref.watch(apiClientProvider));
});

// Payments list provider
final paymentsProvider =
    StateNotifierProvider<PaymentsNotifier, AsyncValue<List<Payment>>>(
  (ref) => PaymentsNotifier(ref.watch(paymentRepositoryProvider)),
);

class PaymentsNotifier extends StateNotifier<AsyncValue<List<Payment>>> {
  final PaymentRepository _repository;
  String _searchQuery = '';
  String? _statusFilter;

  PaymentsNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadPayments();
  }

  Future<void> loadPayments() async {
    state = const AsyncValue.loading();
    try {
      final payments = await _repository.getPayments(
        search: _searchQuery,
        status: _statusFilter,
      );
      state = AsyncValue.data(payments);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> search(String query) async {
    _searchQuery = query;
    await loadPayments();
  }

  Future<void> filterByStatus(String? status) async {
    _statusFilter = status;
    await loadPayments();
  }

  Future<void> refresh() async {
    await loadPayments();
  }

  Future<bool> confirmPayment(int paymentId) async {
    try {
      await _repository.confirmPayment(paymentId);
      await refresh();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> cancelPayment(int paymentId) async {
    try {
      await _repository.cancelPayment(paymentId);
      await refresh();
      return true;
    } catch (e) {
      return false;
    }
  }
}

// Single payment detail provider
final paymentDetailProvider =
    FutureProvider.autoDispose.family<Payment, int>((ref, id) async {
  final repository = ref.watch(paymentRepositoryProvider);
  return await repository.getPaymentDetail(id);
});
