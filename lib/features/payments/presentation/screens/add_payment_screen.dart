import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/models/customer.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../customers/presentation/providers/customers_provider.dart';
import '../providers/payment_provider.dart';

class AddPaymentScreen extends ConsumerStatefulWidget {
  final int? customerId;

  const AddPaymentScreen({
    Key? key,
    this.customerId,
  }) : super(key: key);

  @override
  ConsumerState<AddPaymentScreen> createState() => _AddPaymentScreenState();
}

class _AddPaymentScreenState extends ConsumerState<AddPaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();

  int? _selectedCustomerId;
  String _paymentMethod = 'cash';
  DateTime _paymentDate = DateTime.now();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedCustomerId = widget.customerId;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _paymentDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => _paymentDate = picked);
    }
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCustomerId == null) {
      context.showErrorSnackBar('Mijozni tanlang');
      return;
    }

    setState(() => _isLoading = true);

    try {
      final repository = ref.read(paymentRepositoryProvider);
      await repository.createPayment({
        'customer_id': _selectedCustomerId,
        'amount': int.parse(_amountController.text.trim()),
        'payment_method': _paymentMethod,
        'payment_date': _paymentDate.toIso8601String(),
        'notes': _notesController.text.trim(),
      });

      if (mounted) {
        context.showSuccessSnackBar('To\'lov muvaffaqiyatli qo\'shildi');
        ref.invalidate(paymentsProvider);
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        context.showErrorSnackBar(e.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final customersState = ref.watch(customersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yangi to\'lov'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Customer Selection
            if (widget.customerId == null)
              customersState.when(
                data: (customers) {
                  return DropdownButtonFormField<int>(
                    decoration: const InputDecoration(
                      labelText: 'Mijoz *',
                      prefixIcon: Icon(Icons.person),
                    ),
                    value: _selectedCustomerId,
                    items: customers.map((customer) {
                      return DropdownMenuItem(
                        value: customer.id,
                        child: Text('${customer.name} (${customer.accountNumber})'),
                      );
                    }).toList(),
                    onChanged: _isLoading
                        ? null
                        : (value) {
                            setState(() => _selectedCustomerId = value);
                          },
                    validator: (value) {
                      if (value == null) return 'Mijozni tanlang';
                      return null;
                    },
                  );
                },
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Mijozlarni yuklashda xatolik'),
              )
            else
              FutureBuilder(
                future: ref
                    .read(customerRepositoryProvider)
                    .getCustomerDetail(widget.customerId!),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    final customer = snapshot.data as Customer;
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(customer.name),
                        subtitle: Text(customer.accountNumber),
                      ),
                    );
                  }
                  return const SizedBox();
                },
              ),
            const SizedBox(height: 16),

            // Amount
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'Summa *',
                prefixIcon: Icon(Icons.attach_money),
                suffixText: 'UZS',
              ),
              keyboardType: TextInputType.number,
              validator: (value) => Validators.positiveNumber(value, 'Summa'),
              enabled: !_isLoading,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            // Payment Method
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'To\'lov usuli *',
                prefixIcon: Icon(Icons.payment),
              ),
              value: _paymentMethod,
              items: const [
                DropdownMenuItem(
                  value: 'cash',
                  child: Text('Naqd pul'),
                ),
                DropdownMenuItem(
                  value: 'card',
                  child: Text('Karta'),
                ),
                DropdownMenuItem(
                  value: 'transfer',
                  child: Text('O\'tkazma'),
                ),
                DropdownMenuItem(
                  value: 'online',
                  child: Text('Online to\'lov'),
                ),
              ],
              onChanged: _isLoading
                  ? null
                  : (value) {
                      if (value != null) {
                        setState(() => _paymentMethod = value);
                      }
                    },
            ),
            const SizedBox(height: 16),

            // Payment Date
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_today),
              title: const Text('To\'lov sanasi'),
              subtitle: Text(
                '${_paymentDate.day}.${_paymentDate.month}.${_paymentDate.year}',
              ),
              trailing: const Icon(Icons.edit),
              onTap: _isLoading ? null : _selectDate,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: const BorderSide(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 16),

            // Notes
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Izohlar',
                prefixIcon: Icon(Icons.note),
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              enabled: !_isLoading,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 32),

            // Submit Button
            ElevatedButton(
              onPressed: _isLoading ? null : _handleSubmit,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Text('Saqlash'),
            ),
          ],
        ),
      ),
    );
  }
}
