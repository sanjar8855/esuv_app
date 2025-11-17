import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/routes.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../providers/customers_provider.dart';
import '../widgets/customer_card.dart';

class CustomersListScreen extends ConsumerStatefulWidget {
  const CustomersListScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CustomersListScreen> createState() =>
      _CustomersListScreenState();
}

class _CustomersListScreenState extends ConsumerState<CustomersListScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customersState = ref.watch(customersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mijozlar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // TODO: Show filter dialog
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(AppRoutes.addCustomer);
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
                hintText: 'Qidirish...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(customersProvider.notifier).search('');
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                ref.read(customersProvider.notifier).search(value);
              },
            ),
          ),

          // Customers List
          Expanded(
            child: customersState.when(
              data: (customers) {
                if (customers.isEmpty) {
                  return EmptyState(
                    title: 'Mijozlar topilmadi',
                    message: _searchController.text.isNotEmpty
                        ? 'Qidiruv bo\'yicha mijoz topilmadi'
                        : 'Hali hech qanday mijoz qo\'shilmagan',
                    icon: Icons.people,
                    actionLabel:
                        _searchController.text.isEmpty ? 'Mijoz qo\'shish' : null,
                    onAction: _searchController.text.isEmpty
                        ? () {
                            context.push(AppRoutes.addCustomer);
                          }
                        : null,
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(customersProvider.notifier).refresh();
                  },
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: customers.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final customer = customers[index];
                      return CustomerCard(
                        customer: customer,
                        onTap: () {
                          context.push(
                            AppRoutes.customerDetail.replaceFirst(':id', customer.id.toString()),
                          );
                        },
                      );
                    },
                  ),
                );
              },
              loading: () => const LoadingIndicator(
                message: 'Mijozlar yuklanmoqda...',
              ),
              error: (error, stack) => ErrorDisplay(
                message: error.toString(),
                onRetry: () {
                  ref.read(customersProvider.notifier).refresh();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
