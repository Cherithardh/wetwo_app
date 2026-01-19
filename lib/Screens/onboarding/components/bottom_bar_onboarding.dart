import 'package:flutter/material.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

/// A reusable bottom action bar for onboarding screens.
/// Contains Continue button and optional Skip Personalisation button.
class OnboardingBottomBar extends StatelessWidget {
  final String continueText;
  final VoidCallback onContinue;
  final String? skipText;
  final VoidCallback? onSkip;

  const OnboardingBottomBar({
    super.key,
    this.continueText = 'Continue',
    required this.onContinue,
    this.skipText,
    this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).padding.bottom + 10,
      ),
      decoration: const BoxDecoration(
        color: AppColors.onyx,
        border: Border(top: BorderSide(color: AppColors.darkGrey, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Continue Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.cloudWhite,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: Text(
                continueText,
                style: AppTypography.label1.copyWith(color: AppColors.onyx),
              ),
            ),
          ),

          // Skip Personalisation button (only shows when skipText is provided)
          if (skipText != null && onSkip != null) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: onSkip,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: Opacity(
                    opacity: 0.5,
                    child: Text(
                      skipText!,
                      style: AppTypography.label2.copyWith(
                        color: AppColors.cloudWhite,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
