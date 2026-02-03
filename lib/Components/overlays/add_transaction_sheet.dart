import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Components/dropdowns/payment_method_dropdown.dart';
import '../buttons/sheet_button.dart';
import '../feedback/toast_message.dart';
import 'base_sheet.dart';

class AddTransactionSheet extends StatefulWidget {
  const AddTransactionSheet({super.key});

  @override
  State<AddTransactionSheet> createState() => _AddTransactionSheetState();
}

class _AddTransactionSheetState extends State<AddTransactionSheet> {
  // Input Controllers (created but not managed manually for formatting, thanks to refactor)
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _merchantController = TextEditingController();
  final TextEditingController _itemController =
      TextEditingController(); // What you bought

  @override
  void dispose() {
    _amountController.dispose();
    _merchantController.dispose();
    _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseSheet(
      title: 'Add a Transaction',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Transaction details box (Flex Column)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Amount
              BaseSheetInputRow(
                label: 'Amount',
                type: InputRowType.number,
                placeholder: 'Ex: ₹400',
                initialValue: 40, // int/double
                controller: _amountController,
              ),
              const SizedBox(height: 16),

              // Merchant
              BaseSheetInputRow(
                label: 'Merchant',
                type: InputRowType.text,
                placeholder: 'Ex: Ratnadeep',
                initialValue: 'Alankar',
                controller: _merchantController,
              ),
              const SizedBox(height: 16),

              // What you bought
              BaseSheetInputRow(
                label: 'What you bought',
                type: InputRowType.text,
                placeholder: 'Ex: Groceries',
                initialValue: 'Coke',
                controller: _itemController,
              ),
            ],
          ),

          const SizedBox(height: 16),

          // 2. Payment Method Dropdown
          const PaymentMethodDropdown(),

          const SizedBox(height: 16),

          // 3. Advanced Options box (Placeholder)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.fadeWhite.withValues(
                alpha: 0.1,
              ), // Assumed placeholder style
              // User said "border-radius: 30px;"
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Center(
              child: Text(
                "Advanced Options Placeholder",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // 4. Buttons box
          Row(
            children: [
              // Cancel Button
              Expanded(
                child: SheetButton(
                  buttonText: 'Cancel',
                  colorType: SheetButtonColor.white,
                  onTap: () {
                    Navigator.pop(context, false);
                  },
                ),
              ),
              const SizedBox(width: 16),
              // Add Transaction Button
              Expanded(
                child: SheetButton(
                  buttonText: 'Add Transaction',
                  colorType: SheetButtonColor.black,
                  onTap: () {
                    // Show Success Toast
                    showToastMessage(
                      context,
                      "Transaction Added",
                      type: 'normal',
                    );
                    // Return success
                    Navigator.pop(context, true);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
