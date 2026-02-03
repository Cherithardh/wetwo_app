import 'package:flutter/material.dart';

// Design System
import '../../Design System/colors.dart';
import '../../Design System/typography.dart';

/// Color type for SheetButton styling
enum SheetButtonColor { white, black }

/// Sheet Button
/// A reusable button component for bottom overlay sheets.
///
/// Parameters:
/// - [buttonText]: The text displayed on the button
/// - [colorType]: Button color variant (white or black)
/// - [onTap]: Callback when button is tapped
class SheetButton extends StatelessWidget {
  final String buttonText;
  final SheetButtonColor colorType;
  final VoidCallback onTap;

  const SheetButton({
    super.key,
    required this.buttonText,
    required this.colorType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Determine colors based on colorType
    final Color backgroundColor = colorType == SheetButtonColor.white
        ? AppColors.cloudWhite
        : AppColors.onyx;
    final Color textColor = colorType == SheetButtonColor.white
        ? AppColors.onyx
        : AppColors.cloudWhite;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity, // Fill available width
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: AppColors.onyx.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            buttonText,
            textAlign: TextAlign.center,
            style: AppTypography.label2.copyWith(
              color: textColor,
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
