import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_models.dart';
import '../providers/dashboard_provider.dart';
import '../theme/app_theme.dart';

class AddEditExpenseScreen extends StatefulWidget {
  final Expense? expense;
  final List<Bank> banks;

  const AddEditExpenseScreen({
    Key? key,
    this.expense,
    required this.banks,
  }) : super(key: key);

  @override
  State<AddEditExpenseScreen> createState() => _AddEditExpenseScreenState();
}

class _AddEditExpenseScreenState extends State<AddEditExpenseScreen> {
  late TextEditingController _amountController;
  late TextEditingController _descriptionController;
  late String _selectedCategory;
  late String _selectedPaymentSource;
  late int _selectedDay;
  bool _isLoading = false;

  final List<String> categories = [
    'Food',
    'Travel',
    'Rent',
    'Shopping',
    'Entertainment',
    'Health',
    'Bills',
    'Investment',
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(
      text: widget.expense?.amount.toString() ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.expense?.description ?? '',
    );
    _selectedCategory = widget.expense?.category ?? 'Food';
    _selectedPaymentSource = widget.expense?.paymentSource ?? 'cash';
    _selectedDay = widget.expense?.day ?? DateTime.now().day;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.expense == null ? 'Add Expense' : 'Edit Expense'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Amount field
            TextField(
              controller: _amountController,
              style: const TextStyle(color: Color(0xFF1F2937), fontSize: 16, fontWeight: FontWeight.w500),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'Amount',
                prefixText: '₹ ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Category dropdown
            DropdownButtonFormField<String>(
              style: const TextStyle(color: Color(0xFF1F2937), fontSize: 16),
              value: _selectedCategory,
              items: categories
                  .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: Color(0xFF1F2937)))))
                  .toList(),
              onChanged: (value) {
                setState(() => _selectedCategory = value ?? 'Food');
              },
              decoration: InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Payment source dropdown
            DropdownButtonFormField<String>(
              value: _selectedPaymentSource,
              items: <DropdownMenuItem<String>>[
                const DropdownMenuItem(value: 'cash', child: Text('Cash')),
                ...widget.banks.map(
                  (bank) => DropdownMenuItem(
                    value: 'bank_${bank.id}',
                    child: Text(bank.bankName),
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() => _selectedPaymentSource = value ?? 'cash');
              },
              decoration: InputDecoration(
                labelText: 'Payment Source',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Day field
            TextFormField(
              initialValue: _selectedDay.toString(),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                final day = int.tryParse(value);
                if (day != null && day >= 1 && day <= 31) {
                  _selectedDay = day;
                }
              },
              decoration: InputDecoration(
                labelText: 'Day',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Description field
            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Description (optional)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isLoading ? null : () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleSave,
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSave() async {
    if (_amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an amount')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final amount = double.parse(_amountController.text);

      await context.read<DashboardProvider>().addExpense(
            category: _selectedCategory,
            day: _selectedDay,
            amount: amount,
            paymentSource: _selectedPaymentSource,
            description: _descriptionController.text,
          );

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Expense saved')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
