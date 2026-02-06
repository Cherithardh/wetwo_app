import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Design%20System/typography.dart';
import 'package:wetwo_app/utils/formatters.dart';
import 'package:intl/intl.dart';

/// A reusable base component for all bottom sheets.
///
/// Handles generic styling (colors, corners, padding), the standard header
/// (Title + Close button), and the show/dismiss logic via [BaseSheet.show].
class BaseSheet extends StatelessWidget {
  final String title;
  final Widget child;

  const BaseSheet({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false, // Sheet can extend to bottom edge
      child: Container(
        width: double.infinity,
        // Limit max height so it doesn't go above the safe area
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
        decoration: const BoxDecoration(
          color: AppColors.sheetColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Top Header (fixed, not scrollable)
            _buildHeader(context),
            const SizedBox(height: 28),
            // 2. Content (scrollable)
            Flexible(child: SingleChildScrollView(child: child)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 30, // Match cross icon height
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Centered Title
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.display22.copyWith(
              color: AppColors.onyx,
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
          ),

          // Cross icon positioned right
          Positioned(
            right: 0,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                'assets/icons/navigation/Cross icon.svg',
                width: 30,
                height: 30,
                colorFilter: const ColorFilter.mode(
                  AppColors.onyx,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum InputRowType { text, number, date }

class BaseSheetInputRow extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final InputRowType type;
  final String? placeholder;
  final dynamic initialValue;
  final VoidCallback? onTap;

  const BaseSheetInputRow({
    super.key,
    required this.label,
    required this.controller,
    this.type = InputRowType.text,
    this.placeholder,
    this.initialValue,
    this.onTap,
  });

  @override
  State<BaseSheetInputRow> createState() => _BaseSheetInputRowState();
}

class _BaseSheetInputRowState extends State<BaseSheetInputRow> {
  @override
  void initState() {
    super.initState();
    _formatInitialValue();
  }

  @override
  void didUpdateWidget(BaseSheetInputRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      _formatInitialValue();
    }
  }

  void _formatInitialValue() {
    // Auto-format initial value if provided and controller is empty
    if (widget.initialValue != null && widget.controller.text.isEmpty) {
      if (widget.type == InputRowType.number) {
        double val = 0;
        if (widget.initialValue is num) {
          val = (widget.initialValue as num).toDouble();
        } else if (widget.initialValue is String) {
          String clean = widget.initialValue.replaceAll(RegExp(r'[^0-9.]'), '');
          val = double.tryParse(clean) ?? 0;
        }
        widget.controller.text = '₹${formatMoney(val)}';
      } else if (widget.type == InputRowType.date) {
        if (widget.initialValue is DateTime) {
          widget.controller.text = DateFormat(
            'd MMMM y',
          ).format(widget.initialValue);
        } else {
          widget.controller.text = widget.initialValue.toString();
        }
      } else {
        widget.controller.text = widget.initialValue.toString();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cloudWhite,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Label (Left)
          Text(
            "${widget.label}:",
            style: AppTypography.label1.copyWith(
              color: AppColors.onyx,
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Input (Right)
          Expanded(
            child: widget.type == InputRowType.date
                ? _buildDateInput()
                : _buildTextField(),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField() {
    return TextField(
      controller: widget.controller,
      keyboardType: widget.type == InputRowType.number
          ? TextInputType.number
          : TextInputType.text,
      textAlign: TextAlign.right,
      style: AppTypography.label1.copyWith(
        color: AppColors.onyx.withValues(alpha: 0.60),
        fontFeatures: const [
          FontFeature.disable('liga'),
          FontFeature.disable('clig'),
        ],
      ),
      decoration: InputDecoration.collapsed(
        hintText: widget.placeholder,
        hintStyle: AppTypography.label1.copyWith(
          color: AppColors.onyx.withValues(alpha: 0.20),
        ),
      ),
      inputFormatters: widget.type == InputRowType.number
          ? [_CurrencyFormatter()]
          : [],
    );
  }

  Widget _buildDateInput() {
    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: Text(
        widget.controller.text.isEmpty
            ? (widget.placeholder ?? 'Select Date')
            : widget.controller.text,
        textAlign: TextAlign.right,
        style: AppTypography.label1.copyWith(
          color: AppColors.onyx.withValues(alpha: 0.60),
          fontFeatures: const [
            FontFeature.disable('liga'),
            FontFeature.disable('clig'),
          ],
        ),
      ),
    );
  }
}

class _CurrencyFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Identify if the change is a deletion or addition
    // If just trying to delete '₹', let it happen (handled by treating as empty logic or just stripping)

    // Strip everything except digits
    String numericString = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (numericString.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Parse to double
    double value = double.tryParse(numericString) ?? 0;

    // Format: "₹" + formatMoney(value)
    String formatted = '₹${formatMoney(value)}';

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
