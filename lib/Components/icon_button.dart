import 'package:flutter/material.dart';
import 'package:wetwo_app/Design System/colors.dart';

class AppIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isSmall;
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.isSmall = false,
  });

  @override
  State<AppIconButton> createState() => _AppIconButtonState();
}

class _AppIconButtonState extends State<AppIconButton> {
  bool isPressed = false;
  @override
  Widget build(BuildContext context) {
    double baseSize = widget.isSmall ? 40.0 : 44.0;
    double finalSize = isPressed ? (baseSize - 2) : baseSize;
    return GestureDetector(
      //when button is pressed
      onTapDown: (_) {
        setState(() {
          isPressed = true;
        });
      },

      //when button is released and tap function activated
      onTapUp: (_) {
        setState(() {
          isPressed = false;
        });
        widget.onTap();
      },

      //when button is cancelled
      onTapCancel: () {
        setState(() {
          isPressed = false;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: finalSize,
        height: finalSize,

        // 1. Make it Circular (Move color inside BoxDecoration)
        decoration: BoxDecoration(
          color: AppColors.lightNavyBlue,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.cloudWhite.withValues(alpha: 0.2),
            width: 1.0,
          ),
        ),

        // 2. Center the content
        alignment: Alignment.center,

        // 3. Actually show the Icon!
        child: Icon(
          widget.icon,
          color: AppColors.cloudWhite, // Use your white color
          size: 24, // Standard icon size
        ),
      ),
    );
  }
}
