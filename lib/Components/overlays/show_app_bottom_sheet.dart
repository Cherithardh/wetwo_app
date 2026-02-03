import 'package:flutter/material.dart';

/// Reusable helper function for showing bottom sheets with consistent styling.
///
/// Parameters:
/// - [context]: BuildContext for navigation
/// - [child]: The widget to display in the sheet (e.g., LinkPaymentSheet)
/// - [duration]: Animation duration (default: 300ms)
/// - [isDismissible]: Whether tapping outside closes the sheet (default: true)
Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required Widget child,
  Duration duration = const Duration(milliseconds: 300),
  bool isDismissible = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    isDismissible: isDismissible,
    enableDrag: isDismissible,
    backgroundColor: Colors.transparent,
    transitionAnimationController: AnimationController(
      vsync: Navigator.of(context),
      duration: duration,
    ),
    builder: (context) => child,
  );
}
