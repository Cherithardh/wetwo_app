import 'package:flutter/material.dart';
import '../../../../Design System/colors.dart';
import '../../../../Design System/typography.dart';
import 'bill_logo.dart';

class UpcomingBill extends StatelessWidget {
  final String billName;
  final String dueDate;
  final String logoPath;

  const UpcomingBill({
    super.key,
    required this.billName,
    required this.dueDate,
    required this.logoPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 124,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.darkGrey, // #1E1E20
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. Bill Logo
          BillLogo(logoPath: logoPath),
          const SizedBox(width: 6), // Gap 6px
          // 2. Bill Text
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1a. Bill Name
                Text(
                  billName,
                  style: AppTypography.label3.copyWith(
                    color: AppColors.fadeWhite, // #FCF3EC
                    height: 1.0, // 12px line height / 12px font size = 1.0
                    fontFeatures: [
                      const FontFeature.disable('liga'),
                      const FontFeature.disable('clig'),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                ),

                const SizedBox(height: 4),

                // 1b. Due Date
                Text(
                  dueDate,
                  style: AppTypography.label4.copyWith(
                    color: AppColors.fadeWhite.withValues(alpha: 0.50),
                    height: 1.0, // 10px line height / 10px font size = 1.0
                    fontFeatures: const [
                      FontFeature.disable('liga'),
                      FontFeature.disable('clig'),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
