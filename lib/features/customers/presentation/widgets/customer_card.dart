import 'package:flutter/material.dart';
import '../../../../config/theme.dart';
import '../../../../core/models/customer.dart';
import '../../../../core/utils/formatters.dart';

class CustomerCard extends StatelessWidget {
  final Customer customer;
  final VoidCallback onTap;

  const CustomerCard({
    Key? key,
    required this.customer,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final balanceColor = customer.balance < 0
        ? AppColors.danger
        : customer.balance > 0
            ? AppColors.success
            : AppColors.textLight;

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withOpacity(0.1),
          child: Text(
            customer.name.isNotEmpty
                ? customer.name[0].toUpperCase()
                : '?',
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          customer.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              customer.address,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Text(
                  'Hisob: ${customer.accountNumber}',
                  style: const TextStyle(fontSize: 12),
                ),
                if (customer.hasWaterMeter) ...[
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.water_drop,
                    size: 14,
                    color: AppColors.primary,
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              Formatters.currency(customer.balance),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: balanceColor,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: customer.isActive
                    ? AppColors.success.withOpacity(0.1)
                    : AppColors.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                customer.isActive ? 'Faol' : 'Faol emas',
                style: TextStyle(
                  fontSize: 10,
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
    );
  }
}
