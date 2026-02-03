import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../utils/adaptive_date_picker.dart';

import '../buttons/sheet_button.dart';
import '../feedback/toast_message.dart';
import 'base_sheet.dart';

class EditBillSheet extends StatefulWidget {
  final String initialName;
  final String initialAmount;
  final DateTime initialDate;

  const EditBillSheet({
    super.key,
    required this.initialName,
    required this.initialAmount,
    required this.initialDate,
  });

  @override
  State<EditBillSheet> createState() => _EditBillSheetState();
}

class _EditBillSheetState extends State<EditBillSheet> {
  late TextEditingController _nameController;
  late TextEditingController _amountController;
  late TextEditingController _dateController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _nameController = TextEditingController();
    _amountController = TextEditingController();
    _selectedDate = widget.initialDate;
    _dateController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  void _resetChanges() {
    setState(() {
      _initializeControllers();
    });
  }

  void _saveChanges() {
    // Logic to save changes (e.g., API call) would go here.
    // For now, just show toast and close.

    showToastMessage(context, 'Bill Edited', type: 'normal');

    // Return the new values if needed, or just pop
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BaseSheet(
      title: 'Edit Bill',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Bill Name
          BaseSheetInputRow(
            label: 'Bill Name',
            type: InputRowType.text,
            placeholder: 'Ex: Netflix',
            controller: _nameController,
            initialValue: widget.initialName,
          ),

          const SizedBox(height: 16),

          // 2. Bill Amount
          BaseSheetInputRow(
            label: 'Bill Amount',
            type: InputRowType.number,
            placeholder: 'Ex: ₹650',
            controller: _amountController,
            initialValue: widget.initialAmount,
          ),

          const SizedBox(height: 16),

          // 3. Date
          BaseSheetInputRow(
            label: 'Date',
            type: InputRowType.date,
            placeholder: 'Ex: 2 September 2025',
            controller: _dateController,
            initialValue: _selectedDate,
            onTap: _showDatePicker,
          ),
          const SizedBox(height: 16),

          // 4. Buttons
          Row(
            children: [
              Expanded(
                child: SheetButton(
                  buttonText: 'Reset',
                  colorType: SheetButtonColor.white,
                  onTap: _resetChanges,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SheetButton(
                  buttonText: 'Edit Bill',
                  colorType: SheetButtonColor.black,
                  onTap: _saveChanges,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _showDatePicker() async {
    AdaptiveDatePicker.selectDate(
      context: context,
      initialDate: _selectedDate,
      minDate: DateTime(DateTime.now().year - 1),
      maxDate: DateTime(2100),
      onDateSelected: (newDate) {
        _updateDateText(newDate);
      },
    );
  }

  void _updateDateText(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
    _dateController.text = DateFormat('d MMMM yyyy').format(date);
  }
}
