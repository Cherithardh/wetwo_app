import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

//Formatters
import '../../../utils/formatters.dart';

// Components
import '../../../Components/buttons/icon_button.dart';
import '../components/transaction_white.dart';

// Design System
import '../../../Design System/colors.dart';
import '../../../Design System/typography.dart';

// ---------------------------------------------------------------------------
// Income Source Overlay
// Modal dialog displaying income breakdown and sources
// ---------------------------------------------------------------------------
class IncomeSourceOverlay extends StatelessWidget {
  final double incomeAmount;
  const IncomeSourceOverlay({super.key, required this.incomeAmount});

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
            // 1. Wrapper (Top bar)
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 1a) Income Source text
                  Text(
                    "Income Source",
                    style: AppTypography.heading2.copyWith(
                      color: AppColors.cloudWhite,
                      fontFeatures: const [
                        FontFeature.disable('liga'),
                        FontFeature.disable('clig'),
                      ],
                    ),
                  ),
                  // 1b) Close Icon
                  AppIconButton(
                    size: 30,
                    svgIconPath: 'assets/icons/navigation/Cross icon.svg',
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 2. Earnings this month (Structure)
            Container(
              height: 58,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFF57575B),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: SvgPicture.asset(
                      'assets/illustrations/Income box wave texture.svg',
                      fit: BoxFit.cover,
                      alignment: Alignment.centerLeft,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // 2a) Amount
                      Text(
                        "₹${formatMoney(incomeAmount)}",
                        textAlign: TextAlign.center,
                        style: AppTypography.heading1.copyWith(
                          color: AppColors.cloudWhite,
                          fontWeight: FontWeight.bold,
                          height: 22 / 26,
                          letterSpacing: 0.52,
                          fontFeatures: const [
                            FontFeature.disable('liga'),
                            FontFeature.disable('clig'),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ), // Gap not specified but implied by layout; can remove if strictly "No spacing" refers to layout gap, but text usually needs separation. Checking request... "gap: 4px" was in initial request for 'Earnings this month'.
                      // 2b) Label
                      Text(
                        "Earned this Month",
                        textAlign: TextAlign.center,
                        style: AppTypography.label4.copyWith(
                          color: AppColors.cloudWhite.withValues(alpha: 0.6),
                          fontFeatures: const [
                            FontFeature.disable('liga'),
                            FontFeature.disable('clig'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 3. Wrapper (Income Sources transaction list)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TransactionWhite(
                    iconPath: 'assets/icons/other/cash_stack_icon.svg',
                    merchantName: "Salary",
                    amount: "₹${formatAmountShort(20000)}",
                    percentage: "${(20000 / incomeAmount * 100).round()}%",
                  ),
                  const SizedBox(height: 12),
                  TransactionWhite(
                    iconPath: 'assets/icons/other/desktop_icon.svg',
                    merchantName: "Coding Freelance",
                    amount: "₹${formatAmountShort(4000)}",
                    percentage: "${(4000 / incomeAmount * 100).round()}%",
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
