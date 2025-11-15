import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../config/theme.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../providers/customers_provider.dart';

class CustomerDetailScreen extends ConsumerWidget {
  final int customerId;

  const CustomerDetailScreen({
    Key? key,
    required this.customerId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customerState = ref.watch(customerDetailProvider(customerId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mijoz ma\'lumotlari'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // TODO: Navigate to edit customer
            },
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'payment',
                child: Row(
                  children: [
                    Icon(Icons.payment),
                    SizedBox(width: 8),
                    Text('To\'lov qabul qilish'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'invoice',
                child: Row(
                  children: [
                    Icon(Icons.receipt_long),
                    SizedBox(width: 8),
                    Text('Hisob-raqam yaratish'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'reading',
                child: Row(
                  children: [
                    Icon(Icons.water_drop),
                    SizedBox(width: 8),
                    Text('Ko\'rsatkich yozish'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red),
                    SizedBox(width: 8),
                    Text('O\'chirish', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              switch (value) {
                case 'payment':
                  // TODO: Navigate to add payment
                  break;
                case 'invoice':
                  // TODO: Navigate to create invoice
                  break;
                case 'reading':
                  // TODO: Navigate to add reading
                  break;
                case 'delete':
                  _showDeleteConfirmation(context, ref);
                  break;
              }
            },
          ),
        ],
      ),
      body: customerState.when(
        data: (customer) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(customerDetailProvider(customerId));
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Customer Info Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: AppColors.primary.withOpacity(0.1),
                          child: Text(
                            customer.name.isNotEmpty
                                ? customer.name[0].toUpperCase()
                                : '?',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          customer.name,
                          style: context.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: customer.isActive
                                ? AppColors.success.withOpacity(0.1)
                                : AppColors.secondary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            customer.isActive ? 'Faol' : 'Faol emas',
                            style: TextStyle(
                              color: customer.isActive
                                  ? AppColors.success
                                  : AppColors.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Balance Card
                Card(
                  color: customer.balance < 0
                      ? AppColors.danger.withOpacity(0.1)
                      : customer.balance > 0
                          ? AppColors.success.withOpacity(0.1)
                          : null,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          Icons.account_balance_wallet,
                          size: 40,
                          color: customer.balance < 0
                              ? AppColors.danger
                              : customer.balance > 0
                                  ? AppColors.success
                                  : AppColors.textLight,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Balans',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                Formatters.currency(customer.balance),
                                style: context.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: customer.balance < 0
                                      ? AppColors.danger
                                      : customer.balance > 0
                                          ? AppColors.success
                                          : AppColors.textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (customer.balance < 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.danger,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'QARZ',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Contact Information
                Text(
                  'Aloqa ma\'lumotlari',
                  style: context.textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Column(
                    children: [
                      _InfoTile(
                        icon: Icons.phone,
                        title: 'Telefon',
                        value: customer.phone != null
                            ? Formatters.phone(customer.phone!)
                            : 'Kiritilmagan',
                      ),
                      const Divider(height: 1),
                      _InfoTile(
                        icon: Icons.location_on,
                        title: 'Manzil',
                        value: customer.address,
                      ),
                      if (customer.streetName != null) ...[
                        const Divider(height: 1),
                        _InfoTile(
                          icon: Icons.route,
                          title: 'Ko\'cha',
                          value: customer.streetName!,
                        ),
                      ],
                      if (customer.neighborhoodName != null) ...[
                        const Divider(height: 1),
                        _InfoTile(
                          icon: Icons.apartment,
                          title: 'Mahalla',
                          value: customer.neighborhoodName!,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Account Information
                Text(
                  'Hisob ma\'lumotlari',
                  style: context.textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Card(
                  child: Column(
                    children: [
                      _InfoTile(
                        icon: Icons.numbers,
                        title: 'Hisob raqami',
                        value: Formatters.accountNumber(customer.accountNumber),
                      ),
                      const Divider(height: 1),
                      _InfoTile(
                        icon: Icons.water_drop,
                        title: 'Suv o\'lchagich',
                        value: customer.hasWaterMeter ? 'Bor' : 'Yo\'q',
                        trailing: customer.hasWaterMeter
                            ? const Icon(Icons.check_circle,
                                color: AppColors.success)
                            : const Icon(Icons.cancel, color: AppColors.danger),
                      ),
                      if (customer.familyMembers != null) ...[
                        const Divider(height: 1),
                        _InfoTile(
                          icon: Icons.people,
                          title: 'Oila a\'zolari',
                          value: '${customer.familyMembers} kishi',
                        ),
                      ],
                    ],
                  ),
                ),

                if (customer.notes != null && customer.notes!.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(
                    'Izohlar',
                    style: context.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(customer.notes!),
                    ),
                  ),
                ],

                const SizedBox(height: 24),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // TODO: Navigate to add payment
                        },
                        icon: const Icon(Icons.payment),
                        label: const Text('To\'lov qabul'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Navigate to create invoice
                        },
                        icon: const Icon(Icons.receipt_long),
                        label: const Text('Hisob-raqam'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        loading: () => const LoadingIndicator(
          message: 'Ma\'lumot yuklanmoqda...',
        ),
        error: (error, stack) => ErrorDisplay(
          message: error.toString(),
          onRetry: () {
            ref.invalidate(customerDetailProvider(customerId));
          },
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Mijozni o\'chirish'),
        content: const Text(
          'Rostdan ham bu mijozni o\'chirmoqchimisiz? Bu amalni qaytarib bo\'lmaydi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Delete customer
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
            ),
            child: const Text('O\'chirish'),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Widget? trailing;

  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.grey,
        ),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textDark,
        ),
      ),
      trailing: trailing,
    );
  }
}
