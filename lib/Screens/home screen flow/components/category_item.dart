import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

class CategoryItem extends StatelessWidget {
  final String iconPath;
  final String categoryName;
  final String percentage;
  final String amount;
  final Color iconBgColor;

  const CategoryItem({
    super.key,
    required this.iconPath,
    required this.categoryName,
    required this.percentage,
    required this.amount,
    required this.iconBgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 1. Wrapper (Icon & Category)
        Expanded(
          child: Row(
            children: [
              // 1a. Icon Box
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  iconPath,
                  width: 18,
                  height: 18,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 8),
              // 1b. Category Name
              Expanded(
                child: Text(
                  categoryName,
                  style: AppTypography.label3.copyWith(
                    // 12 M
                    color: AppColors.fadeWhite, // #FCF3EC
                    fontFeatures: const [
                      FontFeature.disable('liga'),
                      FontFeature.disable('clig'),
                    ],
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),

        // 2. Wrapper (Amt & Percentage)
        // justify-content: flex-end; align-items: center; gap: 8px;
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // 2a. Percentage
            Text(
              percentage,
              textAlign: TextAlign.right,
              style: AppTypography.label3.copyWith(
                // 12 M
                color: AppColors.fadeWhite.withValues(
                  alpha: 0.25,
                ), // 25% opacity
                fontFeatures: const [
                  FontFeature.disable('liga'),
                  FontFeature.disable('clig'),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // 2b. Amount
            Text(
              amount,
              textAlign: TextAlign.right,
              style: AppTypography.label3.copyWith(
                // 12 M
                color: AppColors.fadeWhite, // #FCF3EC
                fontWeight: FontWeight.w700, // Bold as requested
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
