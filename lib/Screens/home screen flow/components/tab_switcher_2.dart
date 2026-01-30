import 'package:flutter/material.dart';
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

class TabSwitcher2 extends StatelessWidget {
  final String text1;
  final String text2;
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const TabSwitcher2({
    super.key,
    required this.text1,
    required this.text2,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.cloudWhite.withValues(alpha: 0.20),
            width: 0.8,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _TabButton(
            text: text1,
            isActive: selectedIndex == 0,
            onTap: () => onTabChanged(0),
          ),
          _TabButton(
            text: text2,
            isActive: selectedIndex == 1,
            onTap: () => onTabChanged(1),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback onTap;

  const _TabButton({
    required this.text,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
        padding: isActive
            ? const EdgeInsets.fromLTRB(8, 0, 8, 4)
            : EdgeInsets.zero,
        decoration: BoxDecoration(
          border: isActive
              ? Border(
                  bottom: BorderSide(
                    color: AppColors.turkishOrange.withValues(alpha: 0.85),
                    width: 2,
                  ),
                )
              : const Border(
                  bottom: BorderSide(color: Colors.transparent, width: 0),
                ), // Animate to transparent border to avoid jump
        ),
        child: Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeIn,
            style: AppTypography.label2.copyWith(
              color: isActive
                  ? AppColors.cloudWhite
                  : AppColors.cloudWhite.withValues(alpha: 0.30),
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
            textAlign: TextAlign.center,
            child: Text(text),
          ),
        ),
      ),
    );
  }
}
