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
// Spending Breakdown Overlay
// Modal dialog displaying spending breakdown by category
// ---------------------------------------------------------------------------
class SpendingBreakdownOverlay extends StatefulWidget {
  const SpendingBreakdownOverlay({super.key});
  @override
  State<SpendingBreakdownOverlay> createState() =>
      _SpendingBreakdownOverlayState();
}

class _SpendingBreakdownOverlayState extends State<SpendingBreakdownOverlay> {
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
            // 1. Top Bar Wrapper
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Spending Breakdown",
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  AppIconButton(
                    onTap: () => Navigator.pop(context),
                    svgIconPath: 'assets/icons/navigation/Cross icon.svg',
                    size: 30,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // 2. Spending Summary Wrapper
            SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  Text(
                    "₹19,500",
                    style: AppTypography.heading1.copyWith(
                      color: AppColors.cloudWhite,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Spent this month",
                    style: AppTypography.label4.copyWith(
                      color: AppColors.cloudWhite.withValues(alpha: 0.60),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // 3. Content Wrapper (Timeline & Category List)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 3a. Tab Switcher
                  TabSwitcher2(
                    text1: "Categories",
                    text2: "Transactions",
                    selectedIndex: _selectedTab,
                    onTabChanged: (index) =>
                        setState(() => _selectedTab = index),
                  ),

                  const SizedBox(height: 16),

                  // 3b. Category List
                  if (_selectedTab == 0)
                    const Column(
                      children: [
                        CategoryItem(
                          iconPath:
                              'assets/icons/categories/pizza_slice_icon.svg',
                          iconBgColor: AppColors.purple,
                          categoryName: "Food",
                          percentage: "51%",
                          amount: "₹10k",
                        ),
                        SizedBox(height: 14),
                        CategoryItem(
                          iconPath:
                              'assets/icons/bills/pvr_logo.svg', // Placeholder for Movie
                          iconBgColor: AppColors.turkishOrange,
                          categoryName: "Entertainment",
                          percentage: "49%",
                          amount: "₹9.5k",
                        ),
                      ],
                    ),
                  if (_selectedTab == 1)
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
