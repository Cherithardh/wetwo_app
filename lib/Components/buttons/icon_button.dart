import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';

/// A reusable circular icon button with press animation.
/// Supports both Material icons (IconData) and SVG assets.
class AppIconButton extends StatefulWidget {
  /// Material icon (use this OR svgIconPath, not both)
  final IconData? icon;

  /// Path to SVG asset (use this OR icon, not both)
  final String? svgIconPath;

  final VoidCallback onTap;
  final bool isSmall;
  final double? size;

  const AppIconButton({
    super.key,
    this.icon,
    this.svgIconPath,
    required this.onTap,
    this.isSmall = false,
    this.size,
  }) : assert(
         icon != null || svgIconPath != null,
         'Either icon or svgIconPath must be provided',
       );

  @override
  State<AppIconButton> createState() => _AppIconButtonState();
}

class _AppIconButtonState extends State<AppIconButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    double baseSize = widget.size ?? (widget.isSmall ? 40.0 : 44.0);
    double finalSize = isPressed ? (baseSize - 2) : baseSize;

    return GestureDetector(
      onTapDown: (_) => setState(() => isPressed = true),
      onTapUp: (_) {
        setState(() => isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: finalSize,
        height: finalSize,
        decoration: BoxDecoration(
          color: AppColors.lightNavyBlue,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.cloudWhite.withValues(alpha: 0.2),
            width: 1.0,
          ),
        ),
        alignment: Alignment.center,
        child: _buildIcon(),
      ),
    );
  }

  Widget _buildIcon() {
    if (widget.svgIconPath != null) {
      return SvgPicture.asset(
        widget.svgIconPath!,
        width: 24,
        height: 24,
        colorFilter: const ColorFilter.mode(
          AppColors.cloudWhite,
          BlendMode.srcIn,
        ),
      );
    }
    return Icon(widget.icon, color: AppColors.cloudWhite, size: 24);
  }
}
