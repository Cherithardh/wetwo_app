import 'package:flutter/material.dart';

// Components
import '../../../Components/buttons/icon_button.dart';
import '../components/transaction_white.dart';
import '../components/category_item.dart';
import '../components/tab_switcher_2.dart';

// Design System
import '../../../Design System/colors.dart';
import '../../../Design System/typography.dart';

// ---------------------------------------------------------------------------
// Safe to Spend Overlay
// Modal dialog displaying Safe-to-Spend details and breakdown
// ---------------------------------------------------------------------------
class SafeToSpendOverlay extends StatefulWidget {
  final double spentAmount;
  final double totalSpendableAmount;

  const SafeToSpendOverlay({
    super.key,
    required this.spentAmount,
    required this.totalSpendableAmount,
  });

  @override
  State<SafeToSpendOverlay> createState() => _SafeToSpendOverlayState();
}

class _SafeToSpendOverlayState extends State<SafeToSpendOverlay> {
  int _selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        padding: const EdgeInsets.fromLTRB(0, 8, 0, 16),
        decoration: BoxDecoration(
          color: AppColors.darkGrey,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -----------------------------------------------------------------
            // 1. Top bar (Title + Close Button)
            // -----------------------------------------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Safe to Spend",
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                  ),
                  AppIconButton(
                    onTap: () => Navigator.pop(context),
                    svgIconPath: 'assets/icons/navigation/Cross icon.svg',
                    size: 30,
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  // -----------------------------------------------------------------
                  // 2. PROGRESS BAR SECTION
                  // -----------------------------------------------------------------
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      // Formula: Spent / Total (Clamped to 0.0 - 1.0)
                      value: widget.totalSpendableAmount > 0
                          ? (widget.spentAmount / widget.totalSpendableAmount)
                                .clamp(0.0, 1.0)
                          : 0.0,
                      backgroundColor: AppColors.cloudWhite.withValues(
                        alpha: 0.2,
                      ),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.cloudWhite,
                      ),
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // -----------------------------------------------------------------
                  // 3. SPENT AMOUNT SECTION
                  // -----------------------------------------------------------------
                  Text(
                    "₹${widget.spentAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}", // Format with commas
                    style: AppTypography.heading1.copyWith(
                      color: AppColors.cloudWhite,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    "Spent this Month",
                    style: AppTypography.label4.copyWith(
                      color: AppColors.cloudWhite.withValues(alpha: 0.60),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // -----------------------------------------------------------------
                  // 4. TAB SWITCHER (Categories vs Transactions)
                  // -----------------------------------------------------------------
                  TabSwitcher2(
                    text1: "Categories",
                    text2: "Transactions",
                    selectedIndex: _selectedTab,
                    onTabChanged: (index) =>
                        setState(() => _selectedTab = index),
                  ),
                  const SizedBox(height: 16),

                  // -----------------------------------------------------------------
                  // 5. LIST CONTENT SECTION
                  // -----------------------------------------------------------------
                  if (_selectedTab == 0)
                    const Column(
                      children: [
                        CategoryItem(
                          iconPath:
                              'assets/icons/categories/pizza_slice_icon.svg',
                          iconBgColor: AppColors.purple,
                          categoryName: "Food",
                          percentage: "80%",
                          amount: "₹10k",
                        ),
                        SizedBox(height: 14),
                        CategoryItem(
                          iconPath: 'assets/icons/merchants/adobe.svg',
                          iconBgColor: AppColors.turkishOrange,
                          categoryName: "Adobe",
                          percentage: "20%",
                          amount: "₹2,456",
                        ),
                      ],
                    )
                  else
                    const Column(
                      children: [
                        TransactionWhite(
                          iconPath: 'assets/icons/merchants/adobe.svg',
                          merchantName: "Tommy Hilfiger",
                          amount: "- ₹6,456",
                          date: "02 Jul • Card",
                        ),
                        SizedBox(height: 12),
                        TransactionWhite(
                          iconPath:
                              'assets/icons/categories/pizza_slice_icon.svg',
                          merchantName: "Concu",
                          amount: "- ₹4,000",
                          date: "06 Jul 9:41am",
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
