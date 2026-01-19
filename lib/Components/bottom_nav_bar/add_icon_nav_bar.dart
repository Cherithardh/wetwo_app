import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';

/// The Add button (+) component for the bottom navigation bar.
/// This button has screen-specific functionality that varies based on context.
class AddIconNavBar extends StatelessWidget {
  /// Callback triggered when the button is tapped.
  final VoidCallback? onTap;

  /// Callback triggered on long press start (for quick actions overlay).
  final void Function(LongPressStartDetails)? onLongPressStart;

  /// Callback triggered on long press move (for drag selection).
  final void Function(LongPressMoveUpdateDetails)? onLongPressMoveUpdate;

  /// Callback triggered on long press end (to execute selection).
  final void Function(LongPressEndDetails)? onLongPressEnd;

  const AddIconNavBar({
    super.key,
    this.onTap,
    this.onLongPressStart,
    this.onLongPressMoveUpdate,
    this.onLongPressEnd,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPressStart: onLongPressStart,
      onLongPressMoveUpdate: onLongPressMoveUpdate,
      onLongPressEnd: onLongPressEnd,
      child: Container(
        width: 60,
        height: 60,
        decoration: const BoxDecoration(
          color: AppColors.onyx,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            'assets/icons/actions/Add_light.svg',
            width: 32,
            height: 32,
          ),
        ),
      ),
    );
  }
}
