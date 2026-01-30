import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Design System
import '../../../Design System/colors.dart';
import '../../../Design System/typography.dart';

/// TransactionWhite
/// A compact transaction item with white category icon background.
///
/// Supports two layouts:
/// 1. **Budget Mode**: Title + Amount (Column), with Date below. Key constraint: [date] provided.
/// 2. **Income Mode**: Title (Left) + Percentage & Amount (Right). Key constraint: [percentage] provided.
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

  /// Transaction amount (e.g., "- ₹4,500" or "₹20k")
  final String amount;

  /// Transaction date/time text (e.g., "06 Jul 9:41am").
  /// If provided, renders in "Budget Mode" (Column layout).
  final String? date;

  /// Percentage text (e.g., "83%").
  /// If provided, renders in "Income Mode" (Row layout).
  final String? percentage;

  /// If true, applies specific styling for Budget Card (4px gap, navText).
  /// If false, applies strict styling for Overlays (2px gap, 8px font).
  final bool isBudgetView;

  const TransactionWhite({
    super.key,
    required this.iconPath,
    required this.merchantName,
    required this.amount,
    this.date,
    this.percentage,
    this.isBudgetView = false,
  });

  @override
  Widget build(BuildContext context) {
    // Determine mode based on props
    final isIncomeMode = percentage != null;

    return SizedBox(
      height: 40,
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start, // Changed to start alignment
        children: [
          // 1. CATEGORY ICON
          _CategoryIcon(iconPath: iconPath),

          const SizedBox(width: 10),

          // 2. CONTENT SECTION
          Expanded(
            child: isIncomeMode
                ? _IncomeLayout(
                    merchantName: merchantName,
                    amount: amount,
                    percentage: percentage!,
                  )
                : _BudgetLayout(
                    merchantName: merchantName,
                    amount: amount,
                    date: date ?? '',
                    isBudgetView: isBudgetView,
                  ),
          ),
        ],
      ),
    );
  }
}

/// Category Icon Component
/// White background circle with category icon inside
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

/// Income Layout (Row Based)
/// Title (Left) --- Percentage + Amount (Right)
class _IncomeLayout extends StatelessWidget {
  final String merchantName;
  final String amount;
  final String percentage;

  const _IncomeLayout({
    required this.merchantName,
    required this.amount,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Source Name
        Expanded(
          child: Text(
            merchantName,
            style: AppTypography.label3.copyWith(
              color: AppColors.fadeWhite,
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),

        // Percentage & Amount
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              percentage,
              style: AppTypography.label3.copyWith(
                color: AppColors.fadeWhite.withValues(alpha: 0.25),
                fontFeatures: const [
                  FontFeature.disable('liga'),
                  FontFeature.disable('clig'),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              amount,
              style: AppTypography.label3.copyWith(
                color: AppColors.fadeWhite,
                fontFeatures: const [
                  FontFeature.disable('liga'),
                  FontFeature.disable('clig'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Budget Layout (Column Based)
/// Title + Amount (Row)
/// Date (Bottom)
class _BudgetLayout extends StatelessWidget {
  final String merchantName;
  final String amount;
  final String date;
  final bool isBudgetView;

  const _BudgetLayout({
    required this.merchantName,
    required this.amount,
    required this.date,
    required this.isBudgetView,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Wrapper (Title + Amount)
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                merchantName,
                style: AppTypography.label3.copyWith(
                  color: AppColors.fadeWhite,
                  height: 1.2,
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
            Text(
              amount,
              textAlign: TextAlign.right,
              style: AppTypography.label3.copyWith(
                color: AppColors.fadeWhite.withValues(alpha: 0.5),
                height: 1.2,
                letterSpacing: 0.576,
                fontFeatures: const [
                  FontFeature.disable('liga'),
                  FontFeature.disable('clig'),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 4),
        // Date text
        Text(
          date,
          // Conditional style: navText for Budget, label4(8px) for Overlay
          style: isBudgetView
              ? AppTypography.navText.copyWith(
                  color: AppColors.fadeWhite.withValues(alpha: 0.5),
                  height: 1.6,
                  letterSpacing: 0.4,
                  fontFeatures: const [
                    FontFeature.disable('liga'),
                    FontFeature.disable('clig'),
                  ],
                )
              : AppTypography.label4.copyWith(
                  fontSize: 8,
                  color: AppColors.fadeWhite.withValues(alpha: 0.5),
                  height: 1.6,
                  letterSpacing: 0.4,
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
