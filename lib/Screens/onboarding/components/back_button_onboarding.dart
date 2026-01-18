import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/Design System/colors.dart';

/// A reusable back button for onboarding screens.
/// Circular button with semi-transparent white background and chevron icon.
class OnboardingBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  const OnboardingBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          onTap ??
          () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.cloudWhite.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: SvgPicture.asset(
          'assets/icons/Chevron Left Icon.svg',
          colorFilter: const ColorFilter.mode(
            AppColors.cloudWhite,
            BlendMode.srcIn,
          ),
          width: 24,
          height: 24,
        ),
      ),
    );
  }
}
