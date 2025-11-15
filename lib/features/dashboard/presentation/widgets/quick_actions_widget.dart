import 'package:flutter/material.dart';
import '../../../../config/theme.dart';

class QuickActionsWidget extends StatelessWidget {
  const QuickActionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _QuickActionCard(
          icon: Icons.person_add,
          label: 'Mijoz\nqo\'shish',
          color: AppColors.primary,
          onTap: () {
            // TODO: Navigate to add customer
          },
        ),
        _QuickActionCard(
          icon: Icons.payment,
          label: 'To\'lov\nqabul',
          color: AppColors.success,
          onTap: () {
            // TODO: Navigate to add payment
          },
        ),
        _QuickActionCard(
          icon: Icons.receipt_long,
          label: 'Hisob-raqam',
          color: AppColors.warning,
          onTap: () {
            // TODO: Navigate to invoices
          },
        ),
        _QuickActionCard(
          icon: Icons.water,
          label: 'Ko\'rsatkich',
          color: AppColors.primary,
          onTap: () {
            // TODO: Navigate to meter reading
          },
        ),
        _QuickActionCard(
          icon: Icons.assessment,
          label: 'Hisobot',
          color: AppColors.secondary,
          onTap: () {
            // TODO: Navigate to reports
          },
        ),
        _QuickActionCard(
          icon: Icons.people,
          label: 'Mijozlar',
          color: AppColors.primary,
          onTap: () {
            // TODO: Navigate to customers
          },
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: color,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
