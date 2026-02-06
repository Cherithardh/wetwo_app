import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../utils/adaptive_date_picker.dart';

// Design System
import '../../Design System/colors.dart';
import '../../Design System/typography.dart';

// Overlays
import '../overlays/link_payment_sheet.dart';
import '../overlays/show_app_bottom_sheet.dart';
import '../overlays/edit_bill_sheet.dart';
import '../overlays/action_sheet.dart';
import '../overlays/add_transaction_sheet.dart';
import '../overlays/base_sheet.dart';
import '../buttons/sheet_button.dart';
import '../feedback/toast_message.dart';
import '../../Components/cards/transaction_black.dart';

/// Bill Detail Card
/// A card component displaying bill details with logo, name, date, and amount.
///
/// Layout structure:
/// - Container with 24px vertical padding, 40px border radius
/// - Two main sections with 44px gap:
///   1. Wrapper (Logo + Name/Date)
///   2. Amount (Amount text + Due type)
/// - Yes/No slider for marking bill as paid
class BillDetailCard extends StatefulWidget {
  /// Path to the logo asset (SVG or image)
  final String logoPath;

  /// Name of the bill (e.g., "Netflix", "Electricity")
  final String billName;

  /// Date string (e.g., "Due 15 Oct")
  final String dueDate;

  /// Amount string (e.g., "₹650")
  final String amount;

  /// Due type text (e.g., "/month", "/year")
  final String dueType;

  /// Callback when paid status changes
  final ValueChanged<bool>? onPaidChanged;

  /// Transaction data for LinkPaymentSheet
  final String transactionCategory;
  final String transactionAmount;
  final String transactionDateTime;
  final String transactionIconPath;

  const BillDetailCard({
    super.key,
    required this.logoPath,
    required this.billName,
    required this.dueDate,
    required this.amount,
    required this.dueType,
    required this.transactionCategory,
    required this.transactionAmount,
    required this.transactionDateTime,
    required this.transactionIconPath,
    this.onPaidChanged,
  });

  @override
  State<BillDetailCard> createState() => _BillDetailCardState();
}

class _BillDetailCardState extends State<BillDetailCard> {
  // true = paid (tick active), false = not paid (cross active)
  bool _isPaid = false; // Default: bill not paid, cross is active

  // Helper to check if due date is passed
  bool get _isOverdue {
    try {
      final raw = widget.dueDate.replaceAll('Due', '').trim();
      final parsed = DateFormat("d MMM").parse(raw);
      final now = DateTime.now();
      final due = DateTime(now.year, parsed.month, parsed.day);

      // Reset time components for fair comparison
      final todayDate = DateTime(now.year, now.month, now.day);
      final dueDateDate = DateTime(due.year, due.month, due.day);

      return dueDateDate.isBefore(todayDate) && !_isPaid;
    } catch (_) {
      return false;
    }
  }

  // Internal state for reminder (smart component handles its own state)
  bool _isReminderSet = false;

  // Celebration Stars State
  bool _showStars = false;
  Timer? _starsTimer;

  /// Shows the LinkPaymentSheet and handles slider reset on dismiss
  void _showLinkPaymentSheet() {
    showAppBottomSheet<dynamic>(
      context: context,
      child: LinkPaymentSheet(
        transactionCategory: widget.transactionCategory,
        transactionAmount: widget.transactionAmount,
        transactionDateTime: widget.transactionDateTime,
        transactionIconPath: widget.transactionIconPath,
        onLinkTransaction: () {
          Navigator.pop(context, true);
          // TODO: Link transaction to bill
        },
        onAddTransaction: () {
          Navigator.pop(context, 'OPEN_ADD');
        },
        onLinkExisting: () {
          Navigator.pop(context, 'OPEN_EXISTING');
        },
        onMarkAsPaid: () {
          Navigator.pop(context, true);
          // TODO: Mark bill as paid
        },
      ),
    ).then((result) async {
      // 1. Handle 'Add Transaction' flow
      if (result == 'OPEN_ADD') {
        final addResult = await showAppBottomSheet<bool>(
          context: context,
          child: const AddTransactionSheet(),
        );

        if (addResult == true) {
          setState(() {
            _isPaid = true;
          });
          widget.onPaidChanged?.call(true);
          // Trigger celebration after sheet closes
          _triggerCelebration();
        } else {
          // User cancelled Add Transaction
          setState(() {
            _isPaid = false;
          });
          widget.onPaidChanged?.call(false);
        }
      }
      // 2. Handle 'Link Existing' flow
      else if (result == 'OPEN_EXISTING') {
        final linkResult = await showAppBottomSheet<bool>(
          context: context,
          child: _LinkExistingTransactionSheet(
            onLink: () {
              Navigator.pop(context, true);
            },
          ),
        );

        if (linkResult == true) {
          setState(() {
            _isPaid = true;
          });
          widget.onPaidChanged?.call(true);
          // Trigger celebration after sheet closes
          _triggerCelebration();
        } else {
          setState(() {
            _isPaid = false;
          });
          widget.onPaidChanged?.call(false);
        }
      }
      // 3. Handle Dismiss / Cancel
      else if (result != true) {
        setState(() {
          _isPaid = false;
        });
        widget.onPaidChanged?.call(false);
      }
      // 4. Handle Success (result == true) - e.g. "Yes, Link" or "Mark Paid"
      else if (result == true) {
        // Trigger celebration after sheet closes
        _triggerCelebration();
      }
    });
  }

  void _triggerCelebration() {
    _starsTimer?.cancel();
    // Wait for sheet to fully close (e.g. 200ms)
    _starsTimer = Timer(const Duration(milliseconds: 200), () {
      if (!mounted) return;

      setState(() {
        _showStars = true;
      });

      // Hold for 600ms, then fade out (400ms defined in widget duration)
      // Total duration before hiding = 600ms
      _starsTimer = Timer(const Duration(milliseconds: 1000), () {
        if (mounted) {
          setState(() {
            _showStars = false;
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _starsTimer?.cancel();
    super.dispose();
  }

  // Key for positioning the menu relative to the 3-dot icon
  final GlobalKey _menuIconKey = GlobalKey();
  OverlayEntry? _menuOverlay;

  /// Shows the bill menu popup
  void _showBillMenu() {
    final RenderBox box =
        _menuIconKey.currentContext!.findRenderObject() as RenderBox;
    final Offset position = box.localToGlobal(Offset.zero);
    final Size iconSize = box.size;

    // Position menu: right-aligned with icon, 2px below
    final menuLeft = position.dx + iconSize.width - 150;
    final menuTop = position.dy + iconSize.height + 2;

    _menuOverlay = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Tap-to-dismiss background
          Positioned.fill(
            child: GestureDetector(
              onTap: _hideMenu,
              behavior: HitTestBehavior.opaque,
              child: Container(color: Colors.transparent),
            ),
          ),
          // Menu popup
          Positioned(
            left: menuLeft,
            top: menuTop,
            child: TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 250),
              tween: Tween(begin: 0.0, end: 1.0),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Transform.scale(
                  scale: 0.95 + (0.05 * value),
                  child: Opacity(opacity: value, child: child!),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    width: 150,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.onyx.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildMenuItem(
                          iconPath: 'assets/icons/actions/Pencil.svg',
                          label: 'Edit Bill',
                          onTap: () {
                            _hideMenu();
                            showAppBottomSheet(
                              context: context,
                              child: EditBillSheet(
                                initialName: widget.billName,
                                initialAmount: widget.amount,
                                initialDate:
                                    DateTime.now(), // TODO: use actual date object if available
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        _buildMenuItem(
                          iconPath: 'assets/icons/actions/Delete.svg',
                          label: 'Delete Bill',
                          onTap: () {
                            _hideMenu();
                            final navigator = Navigator.of(context);
                            showAppBottomSheet(
                              context: context,
                              child: CustomActionSheet(
                                title: "Delete this Bill?",
                                description:
                                    "This will permanently remove the bill. This action cannot be undone",
                                actionButtonText1: "Delete Bill",
                                onAction1: () {
                                  navigator.pop(); // Close Action Sheet
                                  showToastMessage(
                                    navigator.context,
                                    "Bill Deleted",
                                    type: 'error',
                                    targetOverlay: navigator.overlay,
                                  );
                                  navigator.pop(); // Close Bill Detail Card
                                },
                                actionButtonText2: "Cancel",
                                onAction2: () {
                                  navigator.pop(); // Close Action Sheet
                                },
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        _buildMenuItem(
                          iconPath: _isReminderSet
                              ? 'assets/icons/ui/Bell_Ring Icon.svg'
                              : 'assets/icons/actions/Notification Icon.svg',
                          label: _isReminderSet
                              ? 'Reminder Set'
                              : 'Set Reminder',
                          onTap: () {
                            _hideMenu();
                            final overlay = Overlay.of(context);

                            if (_isReminderSet) {
                              setState(() {
                                _isReminderSet = false;
                              });
                              showToastMessage(
                                context,
                                "Reminder Removed",
                                type: 'normal',
                                targetOverlay: overlay,
                              );
                              return;
                            }

                            // Parse max date from dueDate string ("Due 15 Oct")
                            DateTime maxDate = DateTime(2100);
                            try {
                              final raw = widget.dueDate
                                  .replaceAll('Due', '')
                                  .trim();
                              final parsed = DateFormat("d MMM").parse(raw);
                              final now = DateTime.now();
                              DateTime candidate = DateTime(
                                now.year,
                                parsed.month,
                                parsed.day,
                              );
                              if (candidate.isBefore(now)) {
                                candidate = DateTime(
                                  now.year + 1,
                                  parsed.month,
                                  parsed.day,
                                );
                              }
                              maxDate = candidate;
                            } catch (_) {}

                            final minDate = DateTime.now().add(
                              const Duration(days: 1),
                            );

                            // Ensure maxDate is valid relative to minDate
                            if (maxDate.isBefore(minDate)) {
                              maxDate = minDate;
                            }

                            AdaptiveDatePicker.selectDate(
                              context: context,
                              initialDate: minDate,
                              minDate: minDate,
                              maxDate: maxDate,
                              onDateSelected: (date) {
                                setState(() {
                                  _isReminderSet = true;
                                });
                                showToastMessage(
                                  context,
                                  "Reminder Set",
                                  type: 'normal',
                                  targetOverlay: overlay,
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_menuOverlay!);
  }

  void _hideMenu() {
    _menuOverlay?.remove();
    _menuOverlay = null;
  }

  /// Builds a single menu item
  Widget _buildMenuItem({
    required String iconPath,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          // Icon container
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: AppColors.onyx.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: SvgPicture.asset(iconPath, width: 14, height: 14),
            ),
          ),
          const SizedBox(width: 6),
          // Text
          Text(
            label,
            style: AppTypography.label3.copyWith(
              color: AppColors.cloudWhite,
              decoration: TextDecoration.none,
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 27, sigmaY: 27), // Frost ~27
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            // Glass effect: semi-transparent dark background
            color: AppColors.onyx.withValues(alpha: 0.3),
            border: Border.all(
              color: AppColors.cloudWhite.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              // Main content
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Wrapper (Logo + Name/Date)
                  _buildLogoAndNameSection(),

                  const SizedBox(height: 44), // gap: 44px
                  // 2. Amount Section
                  _buildAmountSection(),
                ],
              ),
              // Celebration Stars
              Positioned(
                right: 4,
                bottom: 24,
                child: IgnorePointer(
                  child: AnimatedScale(
                    scale: _showStars ? 1.0 : 0.0,
                    duration: _showStars
                        ? const Duration(milliseconds: 300)
                        : const Duration(milliseconds: 400),
                    curve: _showStars ? Curves.easeIn : Curves.easeOut,
                    child: AnimatedOpacity(
                      opacity: _showStars ? 1.0 : 0.0,
                      duration: _showStars
                          ? const Duration(milliseconds: 300)
                          : const Duration(milliseconds: 400),
                      curve: _showStars ? Curves.easeIn : Curves.easeOut,
                      child: SvgPicture.asset(
                        'assets/icons/celebration/stars.svg',
                        width: 60,
                        height: 26,
                      ),
                    ),
                  ),
                ),
              ),

              // Yes/No Slider - positioned absolute bottom-right
              Positioned(
                right: 12,
                bottom: 1, // 25px from bottom of card, adjusted for padding
                child: _buildYesNoSlider(),
              ),

              // "Paid?" text - positioned right: 20px, top: 69px
              Positioned(
                right: 20,
                top: 52, // Adjust for container's vertical padding
                child: Text(
                  'Paid?',
                  textAlign: TextAlign.center,
                  style: AppTypography.label4.copyWith(
                    color: AppColors.cloudWhite.withValues(alpha: 0.4),
                    fontFeatures: const [
                      FontFeature.disable('liga'),
                      FontFeature.disable('clig'),
                    ],
                  ),
                ),
              ),

              // 3-dot horizontal menu icon - positioned right: 26px, top: 24px
              Positioned(
                right: 24,
                top: 24 - 24, // Adjust for container's vertical padding
                child: GestureDetector(
                  key: _menuIconKey,
                  onTap: _showBillMenu,
                  child: Opacity(
                    opacity: 0.5,
                    child: SvgPicture.asset(
                      'assets/icons/actions/3 Dots Horizontal menu icon.svg',
                      width: 18,
                      height: 18,
                      colorFilter: const ColorFilter.mode(
                        AppColors.cloudWhite,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Yes/No Slider Widget
  Widget _buildYesNoSlider() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: AppColors.fadeWhite.withValues(alpha: 0.1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Cross button (top) - active when bill is NOT paid
          _buildSliderButton(
            iconPath: 'assets/icons/navigation/Cross icon.svg',
            isActive: !_isPaid, // Active when _isPaid == false
            onTap: () {
              // If already unpaid, do nothing
              if (!_isPaid) return;

              // If currently Paid, show confirmation to unlink
              final navigator = Navigator.of(context);
              showAppBottomSheet(
                context: context,
                child: CustomActionSheet(
                  title: "Unlink Payment?",
                  description:
                      "This will remove the linked transaction and mark the bill as unpaid",
                  actionButtonText1: "Unlink & Mark as Unpaid",
                  onAction1: () {
                    navigator.pop(); // Close sheet
                    setState(() {
                      _isPaid = false; // Mark as not paid
                    });
                    widget.onPaidChanged?.call(false);
                  },
                  actionButtonText2: "Cancel",
                  onAction2: () {
                    navigator.pop(); // Close sheet
                  },
                ),
              );
            },
          ),
          const SizedBox(height: 8), // gap: 8px
          // Tick button (bottom) - active when bill IS paid
          _buildSliderButton(
            iconPath: 'assets/icons/actions/Tick icon.svg',
            isActive: _isPaid, // Active when _isPaid == true
            onTap: () {
              setState(() {
                _isPaid = true; // Mark as paid visually
              });
              widget.onPaidChanged?.call(true);
              _showLinkPaymentSheet(); // Show sheet directly
            },
          ),
        ],
      ),
    );
  }

  /// Builds a slider button (active or inactive state)
  Widget _buildSliderButton({
    required String iconPath,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    // Active: 34x34, padding 7, purple background
    // Inactive: 32x32, padding 6, onyx 0.04 background
    final double size = isActive ? 34 : 32;
    final double padding = isActive ? 7 : 6;
    final Color backgroundColor = isActive
        ? AppColors.purple
        : AppColors.onyx.withValues(alpha: 0.2);
    final Color iconColor = isActive
        ? AppColors.fadeWhite
        : AppColors.fadeWhite.withValues(alpha: 0.6);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: backgroundColor,
        ),
        child: Center(
          child: SvgPicture.asset(
            iconPath,
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }

  /// 1. Wrapper (Logo + Name/Date)
  Widget _buildLogoAndNameSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // 1a. Logo
          _buildLogo(),

          const SizedBox(width: 16), // gap: 16px
          // 1b. Text Wrapper (Name + Date)
          _buildNameAndDate(),
        ],
      ),
    );
  }

  /// 1a. Logo Container
  Widget _buildLogo() {
    return Container(
      width: 66,
      height: 66,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.darkGrey,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(child: _buildLogoImage()),
    );
  }

  /// Builds the logo image (handles SVG and regular images)
  Widget _buildLogoImage() {
    if (widget.logoPath.endsWith('.svg')) {
      return SvgPicture.asset(widget.logoPath, fit: BoxFit.contain);
    } else {
      return Image.asset(widget.logoPath, fit: BoxFit.contain);
    }
  }

  /// 1b. Text Wrapper (Name + Date)
  Widget _buildNameAndDate() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Name
        Text(
          widget.billName,
          style: AppTypography.heading2.copyWith(
            color: AppColors.cloudWhite,
            fontFeatures: const [
              FontFeature.disable('liga'),
              FontFeature.disable('clig'),
            ],
          ),
        ),

        // Date
        Text(
          widget.dueDate,
          style: AppTypography.label4.copyWith(
            color: _isOverdue
                ? AppColors.red
                : AppColors.fadeWhite.withValues(alpha: 0.5),
            fontFeatures: const [
              FontFeature.disable('liga'),
              FontFeature.disable('clig'),
            ],
          ),
        ),
      ],
    );
  }

  /// 2. Amount Section
  Widget _buildAmountSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2a. Amount Text
          Text(
            widget.amount,
            style: AppTypography.display1.copyWith(
              color: AppColors.cloudWhite,
              fontFeatures: const [
                FontFeature.disable('liga'),
                FontFeature.disable('clig'),
              ],
            ),
          ),

          const SizedBox(width: 2), // gap: 2px
          // 2b. Due Type
          SizedBox(
            width: 70,
            height: 39,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.dueType,
                  style: AppTypography.heading3.copyWith(
                    color: AppColors.fadeWhite.withValues(alpha: 0.4),
                    fontFeatures: const [
                      FontFeature.disable('liga'),
                      FontFeature.disable('clig'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LinkExistingTransactionSheet extends StatelessWidget {
  final VoidCallback onLink;

  const _LinkExistingTransactionSheet({required this.onLink});

  @override
  Widget build(BuildContext context) {
    return BaseSheet(
      title: "Link Existing Transaction",
      child: Column(
        children: [
          // Box containing transaction + button
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.onyx.withValues(alpha: 0.30)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. Transaction Black
                const TransactionBlack(
                  dismissKey: Key("link_demo"),
                  title: "Netflix",
                  amount: "₹650",
                  dateTime: "15 Oct, 10:30 AM",
                  iconPath:
                      'assets/icons/merchants/google_logo.svg', // Placeholder
                  horizontalPadding: 0, // Request: horizontal padding of 0
                ),

                const SizedBox(height: 16),

                // 2. Link this Transaction Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 72),
                  child: SheetButton(
                    buttonText: "Link this Transaction",
                    colorType: SheetButtonColor.black,
                    onTap: onLink,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
