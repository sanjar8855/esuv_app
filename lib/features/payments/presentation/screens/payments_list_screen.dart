import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../config/theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../providers/payment_provider.dart';

class PaymentsListScreen extends ConsumerStatefulWidget {
  const PaymentsListScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<PaymentsListScreen> createState() => _PaymentsListScreenState();
}

class _PaymentsListScreenState extends ConsumerState<PaymentsListScreen> {
  final _searchController = TextEditingController();
  String? _selectedStatus;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final paymentsState = ref.watch(paymentsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('To\'lovlar'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list),
            onSelected: (value) {
              setState(() => _selectedStatus = value == 'all' ? null : value);
              ref.read(paymentsProvider.notifier).filterByStatus(_selectedStatus);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'all', child: Text('Barchasi')),
              const PopupMenuItem(value: 'pending', child: Text('Kutilmoqda')),
              const PopupMenuItem(value: 'confirmed', child: Text('Tasdiqlangan')),
              const PopupMenuItem(value: 'cancelled', child: Text('Bekor qilingan')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Navigate to add payment
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Mijoz nomi yoki raqam...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(paymentsProvider.notifier).search('');
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                ref.read(paymentsProvider.notifier).search(value);
              },
            ),
          ),

          // Payments List
          Expanded(
            child: paymentsState.when(
              data: (payments) {
                if (payments.isEmpty) {
                  return EmptyState(
                    title: 'To\'lovlar yo\'q',
                    message: _searchController.text.isNotEmpty
                        ? 'Qidiruv bo\'yicha to\'lov topilmadi'
                        : 'Hali hech qanday to\'lov amalga oshirilmagan',
                    icon: Icons.payment,
                    actionLabel: _searchController.text.isEmpty ? 'To\'lov qabul qilish' : null,
                    onAction: _searchController.text.isEmpty
                        ? () {
                            // TODO: Navigate to add payment
                          }
                        : null,
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(paymentsProvider.notifier).refresh();
                  },
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: payments.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final payment = payments[index];
                      return _PaymentCard(
                        payment: payment,
                        onTap: () {
                          // TODO: Navigate to payment detail
                        },
                      );
                    },
                  ),
                );
              },
              loading: () => const LoadingIndicator(
                message: 'To\'lovlar yuklanmoqda...',
              ),
              error: (error, stack) => ErrorDisplay(
                message: error.toString(),
                onRetry: () {
                  ref.read(paymentsProvider.notifier).refresh();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  final payment;
  final VoidCallback onTap;

  const _PaymentCard({
    required this.payment,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = payment.confirmed
        ? AppColors.success
        : payment.status == 'pending'
            ? AppColors.warning
            : AppColors.danger;

    final statusText = payment.confirmed
        ? 'Tasdiqlangan'
        : payment.status == 'pending'
            ? 'Kutilmoqda'
            : 'Bekor qilingan';

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: statusColor.withOpacity(0.1),
          child: Icon(
            Icons.payment,
            color: statusColor,
          ),
        ),
        title: Text(
          payment.customerName,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(Formatters.dateTime(payment.paymentDate)),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  _getPaymentMethodIcon(payment.paymentMethod),
                  size: 14,
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                Text(
                  _getPaymentMethodText(payment.paymentMethod),
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      fontSize: 10,
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Text(
          Formatters.currency(payment.amount),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.success,
              ),
        ),
      ),
    );
  }

  IconData _getPaymentMethodIcon(String method) {
    switch (method.toLowerCase()) {
      case 'cash':
        return Icons.money;
      case 'card':
        return Icons.credit_card;
      case 'transfer':
        return Icons.account_balance;
      case 'online':
        return Icons.language;
      default:
        return Icons.payment;
    }
  }

  String _getPaymentMethodText(String method) {
    switch (method.toLowerCase()) {
      case 'cash':
        return 'Naqd';
      case 'card':
        return 'Karta';
      case 'transfer':
        return 'O\'tkazma';
      case 'online':
        return 'Online';
      default:
        return method;
    }
  }
}
