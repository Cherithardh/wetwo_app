import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Design%20System/typography.dart';
import '../buttons/option_selector.dart';

enum PaymentDropdownMode { normal, filter }

class PaymentMethodDropdown extends StatefulWidget {
  final PaymentDropdownMode mode;
  final FontWeight labelFontWeight;

  const PaymentMethodDropdown({
    super.key,
    this.mode = PaymentDropdownMode.normal, // Default to normal (Radio)
    this.labelFontWeight = FontWeight.w500,
  });

  @override
  State<PaymentMethodDropdown> createState() => _PaymentMethodDropdownState();
}

class _PaymentMethodDropdownState extends State<PaymentMethodDropdown> {
  bool _isExpanded = false;

  // Use a Set to handle both single (1 item) and multi selection
  final Set<String> _selectedOptions = {};

  final List<String> _options = [
    "UPI",
    "Debit Card",
    "Credit Card",
    "Cash",
    "Net Banking",
  ];

  void _handleSelection(String option) {
    setState(() {
      if (widget.mode == PaymentDropdownMode.normal) {
        // Radio behavior: Single select with toggle.
        if (_selectedOptions.contains(option)) {
          _selectedOptions.remove(option);
        } else {
          _selectedOptions.clear();
          _selectedOptions.add(option);
        }
      } else {
        // Filter behavior: Checkbox behavior (Multi).
        if (_selectedOptions.contains(option)) {
          _selectedOptions.remove(option);
        } else {
          _selectedOptions.add(option);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Header
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeIn,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cloudWhite,
              borderRadius: _isExpanded
                  ? const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    )
                  : BorderRadius.circular(10),
              border: _isExpanded
                  ? Border.all(color: AppColors.onyx.withValues(alpha: 0.20))
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Payment Method",
                  style: AppTypography.label1.copyWith(
                    fontWeight: widget.labelFontWeight,
                    color: AppColors.onyx,
                    // Ensure font features are inherited or re-applied if needed
                    fontFeatures: const [
                      FontFeature.disable('liga'),
                      FontFeature.disable('clig'),
                    ],
                  ),
                ),
                AnimatedRotation(
                  turns: _isExpanded ? 0.25 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                  child: const Icon(
                    Icons.chevron_right,
                    size: 24,
                    color: AppColors.onyx,
                  ),
                ),
              ],
            ),
          ),
        ),

        // 2. Dropdown List
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
          child: _isExpanded
              ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.cloudWhite,
                    border: Border(
                      left: BorderSide(
                        color: AppColors.onyx.withValues(alpha: 0.20),
                      ),
                      right: BorderSide(
                        color: AppColors.onyx.withValues(alpha: 0.20),
                      ),
                      bottom: BorderSide(
                        color: AppColors.onyx.withValues(alpha: 0.20),
                      ),
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  child: Column(
                    children: _options.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;
                      final isLast = index == _options.length - 1;
                      final isSelected = _selectedOptions.contains(option);

                      return GestureDetector(
                        onTap: () => _handleSelection(option),
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            border: isLast
                                ? null
                                : Border(
                                    bottom: BorderSide(
                                      color: AppColors.onyx.withValues(
                                        alpha: 0.20,
                                      ),
                                    ),
                                  ),
                          ),
                          child: Row(
                            children: [
                              // Selection Control (Radio or Checkbox)
                              if (widget.mode == PaymentDropdownMode.normal)
                                CustomRadioButton(
                                  isSelected: isSelected,
                                  onTap: () => _handleSelection(option),
                                )
                              else
                                CustomCheckbox(
                                  isSelected: isSelected,
                                  onTap: () => _handleSelection(option),
                                ),
                              const SizedBox(width: 8),
                              Text(
                                option,
                                style: AppTypography.paragraph.copyWith(
                                  color: AppColors.onyx.withValues(alpha: 0.70),
                                  fontFeatures: const [
                                    FontFeature.disable('liga'),
                                    FontFeature.disable('clig'),
                                  ],
                                ),
                              ),
                            ],
                          ), // Row
                        ), // Container
                      ); // GestureDetector
                    }).toList(),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
