import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

/// Transaction Black Card Component
/// Displays a transaction item with a black category icon and detailed text.
/// Supports swipe gestures for Edit (Left-to-Right) and Delete (Right-to-Left).
///
/// Layout:
/// - Flex Row (align-items: flex-start)
/// - Left: Category Icon (44x44, Onyx bg)
/// - Right: Transaction Details (Category, Amount, Date)
class TransactionBlack extends StatefulWidget {
  final String category;
  final String amount;
  final String dateTime;
  final String
  iconPath; //TODO: Remove this so that icon comes based on category
  final Key dismissKey;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final double horizontalPadding; // Customizable horizontal padding

  const TransactionBlack({
    super.key,
    required this.dismissKey,
    required this.category,
    required this.amount,
    required this.dateTime,
    required this.iconPath,
    this.onEdit,
    this.onDelete,
    this.horizontalPadding = 20, // Default 20px
  });

  @override
  State<TransactionBlack> createState() => _TransactionBlackState();
}

class _TransactionBlackState extends State<TransactionBlack> {
  // Track swipe progress (0.0 to 1.0)
  double _dragProgress = 0.0;
  // Track if we've already triggered haptic feedback for the current swipe
  bool _hapticTriggered = false;
  // Threshold for action triggering (reduced to 0.25)
  static const double _actionThreshold = 0.25;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: widget.dismissKey,
      dismissThresholds: const {
        DismissDirection.startToEnd: _actionThreshold,
        DismissDirection.endToStart: _actionThreshold,
      },
      // Track drag updates to animate icons and trigger haptics
      onUpdate: (details) {
        setState(() {
          _dragProgress = details.progress;
        });

        // Trigger light impact haptic when crossing the threshold (both ways)
        bool isFull = _dragProgress >= _actionThreshold;
        if (isFull != _hapticTriggered) {
          HapticFeedback.lightImpact();
          _hapticTriggered = isFull;
        }
      },
      // Left-to-Right: Edit (Green Bg, Pencil Icon)
      background: _buildSwipeBackground(
        color: AppColors.green,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        iconPath: 'assets/icons/actions/Pencil.svg',
        iconColor: AppColors.cloudWhite,
      ),
      // Right-to-Left: Delete (Red Bg, Delete Icon)
      secondaryBackground: _buildSwipeBackground(
        color: AppColors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        iconPath: 'assets/icons/actions/Delete.svg',
        iconColor: AppColors.cloudWhite,
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          // Edit Action
          widget.onEdit?.call();
          return false; // Don't dismiss row
        } else if (direction == DismissDirection.endToStart) {
          // Delete Action
          widget.onDelete?.call();
          return false; // Don't dismiss row (wait for confirmation)
        }
        return false;
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: widget.horizontalPadding),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. CATEGORY ICON
            // display: flex; width: 44px; height: 44px; padding: 10px;
            // border-radius: 10px; background: #010101 (Onyx);
            Container(
              width: 44,
              height: 44,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.onyx,
                borderRadius: BorderRadius.circular(10),
              ),
              // svg icon: width: 24px; height: 24px;
              child: Center(
                child: SvgPicture.asset(
                  widget.iconPath,
                  width: 24,
                  height: 24,
                  // Note: Design doesn't specify icon color in specs provided,
                  // but typically icons on dark bg are light.
                  // IF needed: colorFilter: const ColorFilter.mode(AppColors.fadeWhite, BlendMode.srcIn),
                ),
              ),
            ),

            // 2. TRANSACTION TEXT
            // display: flex; padding: 0 20px; flex: 1 0 0;
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 2a. WRAPPER (Category + Amount)
                    // display: flex; justify-content: space-between;
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // i) Category
                        // Label 1 - 16 M, Onyx
                        Text(
                          widget.category,
                          style: AppTypography.label1.copyWith(
                            color: AppColors.onyx,
                            fontFeatures: const [
                              FontFeature.disable('liga'),
                              FontFeature.disable('clig'),
                            ],
                          ),
                        ),

                        // ii) Amount
                        // Label 1 - 16 M, Onyx (50% opacity)
                        Text(
                          widget.amount,
                          textAlign: TextAlign.right,
                          style: AppTypography.label1.copyWith(
                            color: AppColors.onyx.withValues(alpha: 0.5),
                            fontFeatures: const [
                              FontFeature.disable('liga'),
                              FontFeature.disable('clig'),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4), // gap: 4px
                    // 2b. DATE TIME
                    // Nav Text - 10 M, Onyx (50% opacity)
                    Text(
                      widget.dateTime,
                      style: AppTypography.navText.copyWith(
                        color: AppColors.onyx.withValues(alpha: 0.5),
                        fontFeatures: const [
                          FontFeature.disable('liga'),
                          FontFeature.disable('clig'),
                        ],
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

  Widget _buildSwipeBackground({
    required Color color,
    required Alignment alignment,
    required EdgeInsets padding,
    required String iconPath,
    required Color iconColor,
  }) {
    // Determine scale based on drag progress.
    // We want scale to go from ~0.5 (start) to 1.0 (at threshold).
    // _dragProgress is 0.0 -> 1.0 relative to threshold?
    // DismissUpdateDetails.progress is 0.0 to 1.0 where 1.0 is full dismiss.
    // But usually action threshold is ~0.4.
    // So we want scale 1.0 when progress >= 0.4.

    // Normalize progress 0.0 -> 0.4 to Scale 0.5 -> 1.2 (bounce effect) or just 1.0.
    // Let's do 0.5 -> 1.0.
    double scaleProgress = (_dragProgress / _actionThreshold).clamp(0.0, 1.0);
    double scale = 0.5 + (0.5 * scaleProgress);

    return Container(
      alignment: alignment,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        // No border radius as requested
      ),
      child: Transform.scale(
        scale: scale,
        child: SvgPicture.asset(
          iconPath,
          width: 24,
          height: 24,
          colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        ),
      ),
    );
  }
}
