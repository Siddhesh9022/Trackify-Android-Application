import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';

class SavingCard extends StatelessWidget {
  final Saving saving;
  final List<Bank> banks;
  final VoidCallback? onRecordPayment;
  final VoidCallback onDelete;

  const SavingCard({
    Key? key,
    required this.saving,
    required this.banks,
    this.onRecordPayment,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Bank? linkedBank;
    if (saving.bankId != null) {
      try {
        linkedBank = banks.firstWhere((b) => b.id == saving.bankId);
      } catch (e) {
        linkedBank = null;
      }
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      saving.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      saving.savingType,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondaryColor,
                      ),
                    ),
                  ],
                ),
                PopupMenuButton(
                  itemBuilder: (context) => [
                    if (onRecordPayment != null)
                      PopupMenuItem(
                        child: const Text('Record Payment'),
                        onTap: onRecordPayment,
                      ),
                    PopupMenuItem(
                      child: const Text('Delete'),
                      onTap: onDelete,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '₹${saving.amount.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            if (saving.monthlyContribution != null && saving.monthlyContribution! > 0)
              Text(
                'Monthly: ₹${saving.monthlyContribution!.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondaryColor,
                ),
              ),
            if (linkedBank != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Linked: ${linkedBank.bankName}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFA855F7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
