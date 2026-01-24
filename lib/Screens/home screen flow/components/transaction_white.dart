import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Design System
import '../../../Design System/colors.dart';
import '../../../Design System/typography.dart';

/// TransactionWhite
/// A compact transaction item with white category icon background.
/// Used in budget dropdown and other transaction lists.
///
/// Container styling:
/// - Fills available width of parent container
/// - height: 40px
/// - gap: 10px between icon and text
class TransactionWhite extends StatelessWidget {
  /// Path to the category icon asset (SVG)
  final String iconPath;

  /// Merchant/transaction name
  final String merchantName;

  /// Transaction amount (e.g., "- ₹4,500")
  final String amount;

  /// Transaction date/time text (e.g., "06 Jul 9:41am")
  final String dateTime;

  const TransactionWhite({
    super.key,
    required this.iconPath,
    required this.merchantName,
    required this.amount,
    required this.dateTime,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. CATEGORY ICON
          _CategoryIcon(iconPath: iconPath),

          const SizedBox(width: 10),

          // 2. TRANSACTION TEXT
          Expanded(
            child: _TransactionTextSection(
              merchantName: merchantName,
              amount: amount,
              dateTime: dateTime,
            ),
          ),
        ],
      ),
    );
  }
}

/// Category Icon Component
/// White background circle with category icon inside
/// Styling:
/// - 32x32px container
/// - border-radius: 7px
/// - background: white
/// - icon: 18x18px centered, onyx color
class _CategoryIcon extends StatelessWidget {
  final String iconPath;

  const _CategoryIcon({required this.iconPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.cloudWhite,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Center(
        child: SvgPicture.asset(
          iconPath,
          width: 18,
          height: 18,
          fit: BoxFit.contain,
          colorFilter: const ColorFilter.mode(AppColors.onyx, BlendMode.srcIn),
        ),
      ),
    );
  }
}

/// Transaction Text Section
/// Contains wrapper (merchant + amount) and transaction date text
/// Styling:
/// - flex-direction: column
/// - gap: 4x
class _TransactionTextSection extends StatelessWidget {
  final String merchantName;
  final String amount;
  final String dateTime;

  const _TransactionTextSection({
    required this.merchantName,
    required this.amount,
    required this.dateTime,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 2a. WRAPPER (Merchant Name + Amount)
        _TransactionWrapper(merchantName: merchantName, amount: amount),

        const SizedBox(height: 4),

        // 2b. Transaction date/time text
        Text(
          dateTime,
          style: AppTypography.navText.copyWith(
            color: AppColors.fadeWhite.withValues(alpha: 0.5),
            height: 1.2, // Tighter line-height to fit
            letterSpacing: 0.36,
            fontFeatures: const [
              FontFeature.disable('liga'),
              FontFeature.disable('clig'),
            ],
          ),
        ),
      ],
    );
  }
}

/// Transaction Wrapper
/// Contains merchant name (left) and amount (right)
/// Styling:
/// - gap: 5px
/// - align-self: stretch
class _TransactionWrapper extends StatelessWidget {
  final String merchantName;
  final String amount;

  const _TransactionWrapper({required this.merchantName, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Merchant Name
        Expanded(
          child: Text(
            merchantName,
            style: AppTypography.label3.copyWith(
              color: AppColors.fadeWhite,
              height: 1.2, // Tighter line-height to fit
              letterSpacing: 0.23,
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),

        const SizedBox(width: 5),

        // Amount (right-aligned, 50% opacity)
        Text(
          amount,
          textAlign: TextAlign.right,
          style: AppTypography.label3.copyWith(
            color: AppColors.fadeWhite.withValues(alpha: 0.5),
            height: 1.2, // Tighter line-height to fit
            letterSpacing: 0.576,
            fontFeatures: const [
              FontFeature.disable('liga'),
              FontFeature.disable('clig'),
            ],
          ),
        ),
      ],
    );
  }
}
