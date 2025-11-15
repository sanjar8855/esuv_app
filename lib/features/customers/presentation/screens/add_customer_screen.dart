import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/validators.dart';
import '../providers/customers_provider.dart';

class AddCustomerScreen extends ConsumerStatefulWidget {
  const AddCustomerScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends ConsumerState<AddCustomerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _streetController = TextEditingController();
  final _neighborhoodController = TextEditingController();
  final _familyMembersController = TextEditingController();
  final _notesController = TextEditingController();

  bool _hasWaterMeter = false;
  bool _isActive = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _accountNumberController.dispose();
    _streetController.dispose();
    _neighborhoodController.dispose();
    _familyMembersController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final repository = ref.read(customerRepositoryProvider);
      await repository.createCustomer({
        'name': _nameController.text.trim(),
        'phone': _phoneController.text.trim(),
        'address': _addressController.text.trim(),
        'account_number': _accountNumberController.text.trim(),
        'street_name': _streetController.text.trim(),
        'neighborhood_name': _neighborhoodController.text.trim(),
        'family_members': _familyMembersController.text.isNotEmpty
            ? int.parse(_familyMembersController.text)
            : null,
        'has_water_meter': _hasWaterMeter,
        'is_active': _isActive,
        'notes': _notesController.text.trim(),
      });

      if (mounted) {
        context.showSuccessSnackBar('Mijoz muvaffaqiyatli qo\'shildi');
        ref.invalidate(customersProvider);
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yangi mijoz'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Basic Information Section
            Text(
              'Asosiy ma\'lumotlar',
              style: context.textTheme.titleMedium,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Ism Familiya *',
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) => Validators.required(value, 'Ism'),
              enabled: !_isLoading,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Telefon raqam',
                prefixIcon: Icon(Icons.phone),
                hintText: '+998 XX XXX XX XX',
              ),
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value != null && value.isNotEmpty) {
                  return Validators.phone(value);
                }
                return null;
              },
              enabled: !_isLoading,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Manzil *',
                prefixIcon: Icon(Icons.location_on),
              ),
              validator: (value) => Validators.required(value, 'Manzil'),
              enabled: !_isLoading,
              maxLines: 2,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 24),

            // Additional Information Section
            Text(
              'Qo\'shimcha ma\'lumotlar',
              style: context.textTheme.titleMedium,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _streetController,
              decoration: const InputDecoration(
                labelText: 'Ko\'cha',
                prefixIcon: Icon(Icons.route),
              ),
              enabled: !_isLoading,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _neighborhoodController,
              decoration: const InputDecoration(
                labelText: 'Mahalla',
                prefixIcon: Icon(Icons.apartment),
              ),
              enabled: !_isLoading,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _familyMembersController,
              decoration: const InputDecoration(
                labelText: 'Oila a\'zolari soni',
                prefixIcon: Icon(Icons.people),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value != null && value.isNotEmpty) {
                  return Validators.positiveNumber(value, 'Oila a\'zolari soni');
                }
                return null;
              },
              enabled: !_isLoading,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 24),

            // Account Information Section
            Text(
              'Hisob ma\'lumotlari',
              style: context.textTheme.titleMedium,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _accountNumberController,
              decoration: const InputDecoration(
                labelText: 'Hisob raqami *',
                prefixIcon: Icon(Icons.numbers),
                hintText: 'XXXX-XXXX-XXXX',
              ),
              validator: (value) => Validators.required(value, 'Hisob raqami'),
              enabled: !_isLoading,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            SwitchListTile(
              value: _hasWaterMeter,
              onChanged: _isLoading ? null : (value) {
                setState(() => _hasWaterMeter = value);
              },
              title: const Text('Suv o\'lchagich'),
              subtitle: Text(
                _hasWaterMeter ? 'Bor' : 'Yo\'q',
                style: const TextStyle(fontSize: 12),
              ),
              secondary: const Icon(Icons.water_drop),
            ),

            SwitchListTile(
              value: _isActive,
              onChanged: _isLoading ? null : (value) {
                setState(() => _isActive = value);
              },
              title: const Text('Holati'),
              subtitle: Text(
                _isActive ? 'Faol' : 'Faol emas',
                style: const TextStyle(fontSize: 12),
              ),
              secondary: const Icon(Icons.toggle_on),
            ),
            const SizedBox(height: 16),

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
