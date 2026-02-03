import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Design%20System/typography.dart';

/// Shows a custom toast message with fade-in and fade-out animation
void showToastMessage(
  BuildContext context,
  String message, {
  String type = 'error',
  OverlayState? targetOverlay,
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

  // Create an overlay entry
  late OverlayEntry overlayEntry;

  overlayEntry = OverlayEntry(
    builder: (context) => _ToastWidget(
      message: message,
      backgroundColor: backgroundColor,
      onDismiss: () {
        overlayEntry.remove();
      },
    ),
  );

  // Insert the overlay
  final overlay = targetOverlay ?? Overlay.of(context);
  overlay.insert(overlayEntry);
}

class _ToastWidget extends StatefulWidget {
  final String message;
  final Color backgroundColor;
  final VoidCallback onDismiss;

  const _ToastWidget({
    required this.message,
    required this.backgroundColor,
    required this.onDismiss,
  });

  @override
  State<_ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<_ToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // Start fade in
    _controller.forward();

    // After 2 seconds, fade out then dismiss
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _controller.reverse().then((_) {
          widget.onDismiss();
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 50,
      left: 10,
      right: 10,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Material(
          color: Colors.transparent,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 28),
              decoration: BoxDecoration(
                color: widget.backgroundColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                widget.message,
                textAlign: TextAlign.center,
                style: AppTypography.label1.copyWith(
                  color: AppColors.cloudWhite,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
