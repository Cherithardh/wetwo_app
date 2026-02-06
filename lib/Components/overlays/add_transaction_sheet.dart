import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:intl/intl.dart';
import 'package:wetwo_app/utils/adaptive_date_picker.dart';
import 'package:wetwo_app/Design%20System/typography.dart';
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
  // Input Controllers
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _totalAmountController = TextEditingController();
  final TextEditingController _merchantController = TextEditingController();
  final TextEditingController _itemController = TextEditingController();

  // Advanced Options State
  bool _isAdvancedExpanded = false;
  DateTime _selectedDate = DateTime.now();
  int _splitCount = 1;
  List<int> _manualPercentages = [];
  bool _isEditingPercentage = false;
  List<TextEditingController> _percentageControllers = [];
  List<FocusNode> _percentageFocusNodes = [];

  // Dynamic Amount State
  double _baseAmount = 0.0;
  bool _isUpdatingAmount = false;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_updateBaseAmount);
    _totalAmountController.addListener(_updateBaseAmountFromTotal);
    // Sync initial value
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateBaseAmount();
    });
  }

  @override
  void dispose() {
    _amountController.removeListener(_updateBaseAmount);
    _totalAmountController.removeListener(_updateBaseAmountFromTotal);
    _amountController.dispose();
    _totalAmountController.dispose();
    _merchantController.dispose();
    _itemController.dispose();
    for (var c in _percentageControllers) {
      c.dispose();
    }
    for (var f in _percentageFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _updateBaseAmountFromTotal() {
    String text = _totalAmountController.text
        .replaceAll('₹', '')
        .replaceAll(',', '');
    _baseAmount = double.tryParse(text) ?? 0.0;

    // Trigger recalculation of Amount based on current percentage logic
    double percent;
    if (_percentageControllers.isNotEmpty) {
      percent = double.tryParse(_percentageControllers[0].text) ?? 0;
    } else if (_manualPercentages.isNotEmpty &&
        _manualPercentages.length == _splitCount) {
      percent = _manualPercentages[0].toDouble();
    } else {
      // Default: Even split logic for index 0
      int base = (100 / _splitCount).floor();
      int remainder = 100 % _splitCount;
      percent = (base + (0 < remainder ? 1 : 0)).toDouble();
    }

    // Update Amount
    double share = _baseAmount * (percent / 100);
    _isUpdatingAmount = true;
    String formattedShare = share % 1 == 0
        ? share.toInt().toString()
        : share.toStringAsFixed(2);
    _amountController.text = '₹$formattedShare';
    _isUpdatingAmount = false;
  }

  void _updateBaseAmount() {
    if (_isUpdatingAmount) return;
    // Strip ₹ symbol and commas
    String text = _amountController.text
        .replaceAll('₹', '')
        .replaceAll(',', '');
    _baseAmount = double.tryParse(text) ?? 0.0;
  }

  String get _splitPercentage {
    if (_splitCount <= 1) return "100%";

    // Use manual percentages if set and valid for current count
    if (_manualPercentages.isNotEmpty &&
        _manualPercentages.length == _splitCount) {
      return _manualPercentages.join('/');
    }

    // Default Calculate percentage logic
    // e.g. 2 -> 50/50
    // 3 -> 34/33/33
    int base = (100 / _splitCount).floor();
    int remainder = 100 % _splitCount;
    List<String> parts = [];
    for (int i = 0; i < _splitCount; i++) {
      // Distribute remainder
      parts.add((base + (i < remainder ? 1 : 0)).toString());
    }
    return parts.join('/');
  }

  void _dismissKeyboardAndSave() {
    FocusScope.of(context).unfocus();
    if (_isEditingPercentage) {
      _validateAndSavePercentage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _dismissKeyboardAndSave,
      behavior: HitTestBehavior.translucent,
      child: BaseSheet(
        title: 'Add a Transaction',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Transaction details box
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Total Amount (only when splitting)
                if (_splitCount > 1) ...[
                  BaseSheetInputRow(
                    label: 'Total Amount',
                    type: InputRowType.number,
                    placeholder: 'Ex: ₹400',
                    controller: _totalAmountController,
                  ),
                  const SizedBox(height: 16),
                ],
                // Amount (Your Share when splitting)
                BaseSheetInputRow(
                  label: _splitCount > 1 ? 'Your Share' : 'Amount',
                  type: InputRowType.number,
                  placeholder: 'Ex: ₹400',
                  initialValue: 40,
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

            // 3. Advanced Options
            _buildAdvancedOptions(),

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
                      // Validate Split Percentage
                      if (_splitCount > 1) {
                        int sum = 0;
                        if (_isEditingPercentage) {
                          for (var c in _percentageControllers) {
                            sum += int.tryParse(c.text) ?? 0;
                          }
                        } else if (_manualPercentages.isNotEmpty &&
                            _manualPercentages.length == _splitCount) {
                          sum = _manualPercentages.reduce((a, b) => a + b);
                        } else {
                          // Auto split, assume 100
                          sum = 100;
                        }

                        if (sum != 100) {
                          showToastMessage(
                            context,
                            "Total must be 100%",
                            type: 'error',
                          );
                          return;
                        }
                      }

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
      ), // Close GestureDetector
    );
  }

  Widget _buildAdvancedOptions() {
    return GestureDetector(
      onTap: () {
        if (!_isAdvancedExpanded) {
          setState(() {
            _isAdvancedExpanded = true;
          });
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: _isAdvancedExpanded ? Curves.easeOut : Curves.easeIn,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header (Clickable Region based on state)
            GestureDetector(
              onTap: () {
                setState(() {
                  _isAdvancedExpanded = !_isAdvancedExpanded;
                });
              },
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: [
                  Icon(
                    _isAdvancedExpanded
                        ? Icons.keyboard_arrow_down
                        : Icons.chevron_right,
                    size: 18,
                    color: AppColors.onyx,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Advanced Options",
                    textAlign: TextAlign.center,
                    style: AppTypography.label2.copyWith(
                      color: AppColors.onyx,
                      fontFeatures: const [
                        FontFeature.disable('liga'),
                        FontFeature.disable('clig'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Expanded Content
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: _isAdvancedExpanded
                  ? Column(
                      children: [
                        const SizedBox(height: 12),
                        // Date & Time
                        _buildDetailRow(
                          label: "Date & Time:",
                          value: DateFormat(
                            "dd MMM yyyy, hh:mm a",
                          ).format(_selectedDate),
                          onTap: () {
                            AdaptiveDatePicker.selectDateTime(
                              context: context,
                              initialDateTime: _selectedDate,
                              maxDateTime: null,
                              onDateTimeSelected: (date) {
                                setState(() {
                                  _selectedDate = date;
                                });
                              },
                            );
                          },
                        ),

                        const SizedBox(height: 4),

                        // Split Section
                        Column(
                          children: [
                            // Split Number
                            GestureDetector(
                              onTap: () {
                                int oldCount = _splitCount;
                                setState(() {
                                  _splitCount = _splitCount < 5
                                      ? _splitCount + 1
                                      : 1;
                                  _manualPercentages =
                                      []; // Reset manual on count change

                                  // When going from 1 to 2+, copy Amount to Total Amount
                                  if (oldCount == 1 && _splitCount > 1) {
                                    _totalAmountController.text =
                                        _amountController.text;
                                    _updateBaseAmountFromTotal();
                                  }
                                  // When going back to 1, clear Total Amount
                                  if (_splitCount == 1) {
                                    _totalAmountController.clear();
                                  }
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Split with others:",
                                      style: AppTypography.label2.copyWith(
                                        color: AppColors.onyx,
                                        fontFeatures: const [
                                          FontFeature.disable('liga'),
                                          FontFeature.disable('clig'),
                                        ],
                                      ),
                                    ),
                                    // Simple number ticker for now (Keyboard numeric input simulation)
                                    Text(
                                      _splitCount.toString(),
                                      style: AppTypography.label2.copyWith(
                                        color: AppColors.onyx.withValues(
                                          alpha: 0.60,
                                        ),
                                        fontFeatures: const [
                                          FontFeature.disable('liga'),
                                          FontFeature.disable('clig'),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // Percentage
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Percentage:",
                                    style: AppTypography.label3.copyWith(
                                      color: AppColors.onyx.withValues(
                                        alpha: 0.60,
                                      ),
                                      fontFeatures: const [
                                        FontFeature.disable('liga'),
                                        FontFeature.disable('clig'),
                                      ],
                                    ),
                                  ),
                                  _buildPercentageInput(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTypography.label2.copyWith(
                color: AppColors.onyx,
                fontFeatures: const [
                  FontFeature.disable('liga'),
                  FontFeature.disable('clig'),
                ],
              ),
            ),
            Text(
              value,
              style: AppTypography.label2.copyWith(
                color: AppColors.onyx.withValues(alpha: 0.60),
                fontFeatures: const [
                  FontFeature.disable('liga'),
                  FontFeature.disable('clig'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _startEditingPercentage() {
    if (_splitCount <= 1) return;

    List<String> currentValues = _splitPercentage.split('/');
    _percentageControllers = List.generate(
      _splitCount,
      (index) => TextEditingController(
        text: index < currentValues.length ? currentValues[index] : "",
      ),
    );
    _percentageFocusNodes = List.generate(_splitCount, (index) => FocusNode());

    setState(() {
      _isEditingPercentage = true;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_percentageFocusNodes.isNotEmpty) {
        _percentageFocusNodes[0].requestFocus();
      }
    });
  }

  void _onPercentageChanged(int index, String value) {
    // 1. Validate input
    int? newValue = int.tryParse(value);
    if (newValue == null) return; // Ignore non-numeric input temporarily

    // 2. Calculate sum of indices 0 to index
    int currentSum = 0;
    for (int i = 0; i <= index; i++) {
      int val = int.tryParse(_percentageControllers[i].text) ?? 0;
      currentSum += val;
    }

    // 3. Calculate remaining
    int remaining = 100 - currentSum;
    if (remaining < 0) remaining = 0; // Prevent negative

    // 4. Distribute to subsequent fields (index + 1 to end)
    int remainingFieldsCount = _splitCount - 1 - index;
    if (remainingFieldsCount > 0) {
      int amountPerField = (remaining / remainingFieldsCount).floor();
      int remainder = remaining % remainingFieldsCount;

      for (int i = index + 1; i < _splitCount; i++) {
        // Distribute remainder to first few fields
        int val = amountPerField + (i - (index + 1) < remainder ? 1 : 0);

        // Update controller text ensuring we don't trigger listener loop or lose cursor if proper
        // But changing other controllers is safe.
        // We use text setting, which doesn't trigger onChanged for THAT controller usually,
        // but here we are changing distinct controllers.

        // To avoid cursor jumping in *current* field, we don't touch it.
        // We only touch subsequent ones.
        String newText = val.toString();
        if (_percentageControllers[i].text != newText) {
          _percentageControllers[i].text = newText;
        }
      }
    }

    // 5. Update Amount based on First Person's Share (if index 0 changed)
    if (index == 0) {
      double share = _baseAmount * (newValue / 100);
      _isUpdatingAmount = true;
      String formattedShare = share % 1 == 0
          ? share.toInt().toString()
          : share.toStringAsFixed(2);
      _amountController.text = '₹$formattedShare';
      _isUpdatingAmount = false;
    }
  }

  void _validateAndSavePercentage() {
    int sum = 0;
    List<int> values = [];
    for (var c in _percentageControllers) {
      int? v = int.tryParse(c.text);
      if (v == null) {
        showToastMessage(context, "Invalid number", type: 'error');
        return;
      }
      values.add(v);
      sum += v;
    }

    if (sum != 100) {
      showToastMessage(context, "Total must be 100%", type: 'error');
      return;
    }

    setState(() {
      _manualPercentages = values;
      _isEditingPercentage = false;
    });

    for (var c in _percentageControllers) {
      c.dispose();
    }
    for (var f in _percentageFocusNodes) {
      f.dispose();
    }
    _percentageControllers = [];
    _percentageFocusNodes = [];
  }

  Widget _buildPercentageInput() {
    if (!_isEditingPercentage) {
      return GestureDetector(
        onTap: () {
          if (_splitCount > 1) _startEditingPercentage();
        },
        child: Text(
          _splitPercentage,
          style: AppTypography.label3.copyWith(
            color: AppColors.onyx.withValues(alpha: 0.60),
            fontFeatures: const [
              FontFeature.disable('liga'),
              FontFeature.disable('clig'),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(_splitCount, (index) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 30,
              child: TextField(
                controller: _percentageControllers[index],
                focusNode: _percentageFocusNodes[index],
                keyboardType: TextInputType.number,
                textInputAction: index == _splitCount - 1
                    ? TextInputAction.done
                    : TextInputAction.next,
                textAlign: TextAlign.center,
                onChanged: (value) => _onPercentageChanged(index, value),
                style: AppTypography.label3.copyWith(
                  color: AppColors.onyx.withValues(alpha: 0.60),
                  fontFeatures: const [
                    FontFeature.disable('liga'),
                    FontFeature.disable('clig'),
                  ],
                ),
                decoration: const InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  hintText: "0",
                ),
                onSubmitted: (_) {
                  if (index == _splitCount - 1) {
                    _validateAndSavePercentage();
                  } else {
                    _percentageFocusNodes[index + 1].requestFocus();
                  }
                },
              ),
            ),
            if (index < _splitCount - 1)
              Text(
                "/",
                style: AppTypography.label3.copyWith(
                  color: AppColors.onyx.withValues(alpha: 0.60),
                ),
              ),
          ],
        );
      }),
    );
  }
}
