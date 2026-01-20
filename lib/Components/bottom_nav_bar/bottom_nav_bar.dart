import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Components
import 'add_icon_nav_bar.dart';

/// Data class representing a navigation item.
class NavItemData {
  final String label;
  final String iconPath;

  const NavItemData({required this.label, required this.iconPath});
}

/// The bottom navigation bar component.
/// Includes the gradient blur background, nav items pill, and the Add button.
class BottomNavBar extends StatelessWidget {
  /// Currently selected tab index (0=Home, 1=Goals, 2=Bills, 3=Transactions).
  final int selectedIndex;

  /// Callback when a tab is tapped. Returns the new index.
  final ValueChanged<int> onItemTapped;

  /// Callback when the Add button is tapped.
  final VoidCallback? onAddTapped;

  /// Callbacks for Add button long press (for quick actions overlay).
  final void Function(LongPressStartDetails)? onAddLongPressStart;
  final void Function(LongPressMoveUpdateDetails)? onAddLongPressMoveUpdate;
  final void Function(LongPressEndDetails)? onAddLongPressEnd;

  /// The navigation items configuration.
  static const List<NavItemData> _items = [
    NavItemData(label: 'Home', iconPath: 'assets/icons/ui/Home.svg'),
    NavItemData(label: 'Goals', iconPath: 'assets/icons/ui/Trending up.svg'),
    NavItemData(label: 'Bills', iconPath: 'assets/icons/ui/Bill Icon.svg'),
    NavItemData(
      label: 'Transactions',
      iconPath: 'assets/icons/ui/Wallet Icon.svg',
    ),
  ];

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    this.onAddTapped,
    this.onAddLongPressStart,
    this.onAddLongPressMoveUpdate,
    this.onAddLongPressEnd,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 88,
      child: Stack(
        children: [
          // ---------------------------------------------------------
          // LAYER 1: Gradient Blur Background (doesn't block touches)
          // ---------------------------------------------------------
          Positioned.fill(
            child: IgnorePointer(
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                  child: ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return const LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black, // 0% - fully visible
                          Color(0x80000000), // 50% opacity at 61%
                          Colors.transparent, // 0% opacity at 100% (top)
                        ],
                        stops: [0.0, 0.39, 0.62],
                      ).createShader(bounds);
                    },
                    blendMode: BlendMode.dstIn,
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.03),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ---------------------------------------------------------
          // LAYER 2: Nav Bar Content (positioned at bottom)
          // ---------------------------------------------------------
          Positioned(
            left: 16,
            right: 16,
            bottom: 28,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Nav Bar Pill Container
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.onyx,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_items.length, (index) {
                      final item = _items[index];
                      final isSelected = selectedIndex == index;
                      return _NavItem(
                        label: item.label,
                        iconPath: item.iconPath,
                        isSelected: isSelected,
                        onTap: () => onItemTapped(index),
                      );
                    }),
                  ),
                ),

                // Add Button
                AddIconNavBar(
                  onTap: onAddTapped,
                  onLongPressStart: onAddLongPressStart,
                  onLongPressMoveUpdate: onAddLongPressMoveUpdate,
                  onLongPressEnd: onAddLongPressEnd,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A single navigation item widget.
/// Shows icon + label when selected, only icon when unselected.
/// Uses animated transitions matching Figma: Smart Animate, Ease In, 300ms.
class _NavItem extends StatelessWidget {
  final String label;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.fadeWhite : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon with animated color
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: SvgPicture.asset(
                iconPath,
                key: ValueKey('$iconPath-$isSelected'),
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(
                  isSelected ? AppColors.onyx : AppColors.fadeWhite,
                  BlendMode.srcIn,
                ),
              ),
            ),

            // Label with animated width and opacity
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeIn,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeIn,
                opacity: isSelected ? 1.0 : 0.0,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: isSelected ? 6 : 0),
                    if (isSelected)
                      Text(
                        label,
                        style: AppTypography.navText.copyWith(
                          color: AppColors.onyx,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
