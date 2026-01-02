import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Design%20System/typography.dart';

/// Shows a custom toast message SnackBar with fade-in animation
///
/// Usage:
/// ```dart
/// // Error message (red)
/// showToastMessage(context, 'Error occurred', type: 'error');
///
/// // Normal message (purple)
/// showToastMessage(context, 'Profile photo deleted', type: 'normal');
/// ```
void showToastMessage(
  BuildContext context,
  String message, {
  String type = 'error',
}) {
  // Determine color based on type
  Color backgroundColor;
  switch (type) {
    case 'normal':
      backgroundColor = AppColors.purple;
      break;
    case 'error':
    default:
      backgroundColor = AppColors.red;
      break;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        builder: (context, value, child) {
          return Opacity(opacity: value, child: child);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 28),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: AppTypography.label1.copyWith(color: AppColors.cloudWhite),
          ),
        ),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.only(left: 10, right: 10),
      duration: const Duration(seconds: 2),
    ),
  );
}
