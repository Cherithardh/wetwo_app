import 'package:flutter/material.dart';

import 'base_sheet.dart';

// Design System
import '../../Design System/colors.dart';
import '../../Design System/typography.dart';

// Components
import '../buttons/sheet_button.dart';
import '../cards/transaction_black.dart';

/// Link Payment Sheet
/// A bottom sheet for linking payments to bills.
///
/// Parameters:
/// - [transactionCategory]: Category of the recommended transaction
/// - [transactionAmount]: Amount of the recommended transaction
/// - [transactionDateTime]: Date/time of the recommended transaction
/// - [transactionIconPath]: Icon path for the transaction category
/// - [onClose]: Callback when sheet is dismissed
/// - [onLinkTransaction]: Callback when "Yes, Link this Transaction" is tapped
/// - [onAddTransaction]: Callback when "Add a Transaction" is tapped
/// - [onLinkExisting]: Callback when "Link Existing Transaction" is tapped
/// - [onMarkAsPaid]: Callback when "Mark as Paid, Link Later" is tapped

class LinkPaymentSheet extends StatelessWidget {
  final String transactionCategory;
  final String transactionAmount;
  final String transactionDateTime;
  final String transactionIconPath;

  final VoidCallback onLinkTransaction;
  final VoidCallback onAddTransaction;
  final VoidCallback onLinkExisting;
  final VoidCallback onMarkAsPaid;

  const LinkPaymentSheet({
    super.key,
    required this.transactionCategory,
    required this.transactionAmount,
    required this.transactionDateTime,
    required this.transactionIconPath,

    required this.onLinkTransaction,
    required this.onAddTransaction,
    required this.onLinkExisting,
    required this.onMarkAsPaid,
  });

  @override
  Widget build(BuildContext context) {
    return BaseSheet(title: 'Link Payment', child: _buildLinkPaymentSection());
  }

  /// 2. Link Payment Section - Column with gap 16px
  Widget _buildLinkPaymentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 2.1 Recommended Link Section
        _buildRecommendedLinkSection(),

        const SizedBox(height: 16), // gap: 16px
        // 2.2 Action Buttons
        SheetButton(
          buttonText: 'Add a Transaction',
          colorType: SheetButtonColor.white,
          onTap: onAddTransaction,
        ),

        const SizedBox(height: 16),

        SheetButton(
          buttonText: 'Link Existing Transaction',
          colorType: SheetButtonColor.white,
          onTap: onLinkExisting,
        ),

        const SizedBox(height: 16),

        SheetButton(
          buttonText: 'Mark as Paid, Link Later',
          colorType: SheetButtonColor.white,
          onTap: onMarkAsPaid,
        ),
      ],
    );
  }

  /// 2.1 Recommended Link Section
  Widget _buildRecommendedLinkSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cloudWhite,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          // Text: "Is this the payment of your bill?"
          Text(
            'Is this the payment of your bill?',
            textAlign: TextAlign.center,
            style: AppTypography.label1.copyWith(
              color: AppColors.onyx,
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
          ),

          const SizedBox(height: 20), // gap: 20px
          // Transaction Card with custom padding (10px instead of 20px)
          TransactionBlack(
            dismissKey: const ValueKey('recommended_transaction'),
            category: transactionCategory,
            amount: transactionAmount,
            dateTime: transactionDateTime,
            iconPath: transactionIconPath,
            horizontalPadding: 10, // Custom 10px padding
          ),

          const SizedBox(height: 20), // gap: 20px
          // Button: "Yes, Link this Transaction" with 48px horizontal padding
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: SheetButton(
              buttonText: 'Yes, Link this Transaction',
              colorType: SheetButtonColor.black,
              onTap: onLinkTransaction,
            ),
          ),
        ],
      ),
    );
  }
}
