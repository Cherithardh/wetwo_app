import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Design%20System/typography.dart';

/// Shows a custom error message SnackBar with fade-in animation
///
/// Usage:
/// ```dart
/// showErrorMessage(context, 'Your error message here');
/// ```
void showErrorMessage(BuildContext context, String message) {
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
            color: AppColors.red,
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
