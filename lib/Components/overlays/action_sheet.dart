import 'package:flutter/material.dart';
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

class CustomActionSheet extends StatelessWidget {
  final String title;
  final String description;
  final String actionButtonText1;
  final VoidCallback onAction1;
  final String actionButtonText2;
  final VoidCallback onAction2;

  const CustomActionSheet({
    super.key,
    required this.title,
    required this.description,
    required this.actionButtonText1,
    required this.onAction1,
    required this.actionButtonText2,
    required this.onAction2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 377px; (Fill size with 8px margin)
      margin: const EdgeInsets.fromLTRB(8, 0, 8, 32),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.darkGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // flex-direction: column
        children: [
          // 1. Title and Description
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            width: double.infinity, // align-self: stretch
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.davysGrey, width: 0.5),
              ),
            ),
            child: Column(
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTypography.label3.copyWith(
                    color: AppColors.cloudWhite.withValues(alpha: 0.5),
                    fontFeatures: const [
                      FontFeature.disable('liga'),
                      FontFeature.disable('clig'),
                    ],
                  ),
                ),
                const SizedBox(height: 4), // gap: 4px
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: AppTypography.label3.copyWith(
                    color: AppColors.cloudWhite.withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFeatures: const [
                      FontFeature.disable('liga'),
                      FontFeature.disable('clig'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 2. Action Button 1
          GestureDetector(
            onTap: onAction1,
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 17),
              width: double.infinity, // align-self: stretch
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppColors.davysGrey, width: 0.5),
                ),
              ),
              alignment: Alignment
                  .center, // justify-content: center, align-items: center
              child: Text(
                actionButtonText1,
                textAlign: TextAlign.center,
                style: AppTypography.paragraph.copyWith(
                  color: AppColors.turkishOrange,
                  height: 22 / 16,
                  fontFeatures: const [
                    FontFeature.disable('liga'),
                    FontFeature.disable('clig'),
                  ],
                ),
              ),
            ),
          ),

          // 3. Action Button 2
          GestureDetector(
            onTap: onAction2,
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 17),
              width: double.infinity,
              alignment: Alignment.center,
              child: Text(
                actionButtonText2,
                textAlign: TextAlign.center,
                style: AppTypography.paragraph.copyWith(
                  color: AppColors.fadeWhite,
                  height: 22 / 16,
                  fontFeatures: const [
                    FontFeature.disable('liga'),
                    FontFeature.disable('clig'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
