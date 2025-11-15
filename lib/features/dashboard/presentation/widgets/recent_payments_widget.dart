import 'package:flutter/material.dart';
import '../../../../config/theme.dart';
import '../../../../core/models/payment.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/empty_state.dart';

class RecentPaymentsWidget extends StatelessWidget {
  final List<Payment> payments;

  const RecentPaymentsWidget({
    Key? key,
    required this.payments,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (payments.isEmpty) {
      return const EmptyState(
        title: 'To\'lovlar yo\'q',
        message: 'Hali hech qanday to\'lov amalga oshirilmagan',
        icon: Icons.payment,
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: payments.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final payment = payments[index];
        return _PaymentCard(payment: payment);
      },
    );
  }
}

class _PaymentCard extends StatelessWidget {
  final Payment payment;

  const _PaymentCard({required this.payment});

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
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                statusText,
                style: TextStyle(
                  fontSize: 12,
                  color: statusColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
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
        onTap: () {
          // TODO: Navigate to payment detail
        },
      ),
    );
  }
}
