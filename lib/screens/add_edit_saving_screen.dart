import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_models.dart';
import '../providers/dashboard_provider.dart';

class AddEditSavingScreen extends StatefulWidget {
  final Saving? saving;
  final List<Bank> banks;

  const AddEditSavingScreen({
    Key? key,
    this.saving,
    required this.banks,
  }) : super(key: key);

  @override
  State<AddEditSavingScreen> createState() => _AddEditSavingScreenState();
}

class _AddEditSavingScreenState extends State<AddEditSavingScreen> {
  late TextEditingController _nameController;
  late TextEditingController _amountController;
  late TextEditingController _monthlyContributionController;
  late TextEditingController _descriptionController;
  late String _selectedSavingType;
  int? _selectedBankId;
  int _selectedSIPDay = 1;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.saving?.name ?? '');
    _amountController = TextEditingController(
      text: widget.saving?.amount.toString() ?? '',
    );
    _monthlyContributionController = TextEditingController(
      text: widget.saving?.monthlyContribution?.toString() ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.saving?.description ?? '',
    );
    _selectedSavingType = widget.saving?.savingType ?? 'General';
    _selectedBankId = widget.saving?.bankId;
    _selectedSIPDay = widget.saving?.sipDay ?? 1;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _monthlyContributionController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.saving == null ? 'Add Saving' : 'Edit Saving'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Name field
            TextField(
              controller: _nameController,
              style: const TextStyle(color: Color(0xFF1F2937), fontSize: 16, fontWeight: FontWeight.w500),
              decoration: InputDecoration(
                hintText: 'Saving Name',
                prefixIcon: const Icon(Icons.label),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Saving type dropdown
            DropdownButtonFormField<String>(
              value: _selectedSavingType,
              items: <DropdownMenuItem<String>>[
                const DropdownMenuItem(value: 'General', child: Text('General')),
                const DropdownMenuItem(value: 'SIP', child: Text('SIP')),
                const DropdownMenuItem(value: 'FD', child: Text('Fixed Deposit')),
                const DropdownMenuItem(value: 'RD', child: Text('Recurring Deposit')),
              ],
              onChanged: (value) {
                setState(() => _selectedSavingType = value ?? 'General');
              },
              decoration: InputDecoration(
                labelText: 'Type',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Amount field
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'Current Amount',
                prefixText: '₹ ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Monthly contribution field
            TextField(
              controller: _monthlyContributionController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: 'Monthly Contribution',
                prefixText: '₹ ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Bank dropdown (for SIP)
            if (_selectedSavingType == 'SIP')
              DropdownButtonFormField<int?>(
                value: _selectedBankId,
                items: <DropdownMenuItem<int?>>[
                  const DropdownMenuItem(
                    value: null,
                    child: Text('No Bank'),
                  ),
                  ...widget.banks.map(
                    (bank) => DropdownMenuItem(
                      value: bank.id,
                      child: Text(bank.bankName),
                    ),
                  ),
                ],
                onChanged: (value) {
                  setState(() => _selectedBankId = value);
                },
                decoration: InputDecoration(
                  labelText: 'Link to Bank (Optional)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            if (_selectedSavingType == 'SIP') const SizedBox(height: 16),
            // SIP day field (for SIP)
            if (_selectedSavingType == 'SIP')
              TextFormField(
                initialValue: _selectedSIPDay.toString(),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final day = int.tryParse(value);
                  if (day != null && day >= 1 && day <= 28) {
                    _selectedSIPDay = day;
                  }
                },
                decoration: InputDecoration(
                  labelText: 'SIP Day (1-28)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            if (_selectedSavingType == 'SIP') const SizedBox(height: 16),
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
    if (_nameController.text.isEmpty || _amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final amount = double.parse(_amountController.text);
      final monthlyContribution =
          _monthlyContributionController.text.isNotEmpty
              ? double.parse(_monthlyContributionController.text)
              : null;

      await context.read<DashboardProvider>().addSaving(
            savingType: _selectedSavingType,
            name: _nameController.text,
            amount: amount,
            monthlyContribution: monthlyContribution,
            bankId: _selectedBankId,
            sipDay: _selectedSIPDay,
            description: _descriptionController.text,
          );

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Saving saved')),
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
