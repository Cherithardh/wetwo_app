import 'package:flutter/material.dart';

// Design System
import '../../../Design System/colors.dart';
import '../../../Design System/typography.dart';

// Components
import 'transaction_white.dart';

/// BudgetOverviewBox
/// A card showing budget category with progress bar indicating spend vs budget.
/// Tapping the amount wrapper expands to show transaction list.
///
/// Container styling:
/// - padding: 12px 16px
/// - border-radius: 10px (or 10px 10px 0 0 when expanded)
/// - border: 1px solid rgba(255, 255, 255, 0.30)
/// - gap between children: 14px
class BudgetOverviewBox extends StatefulWidget {
  /// Category name (e.g., "Childcare", "Shopping")
  final String category;

  /// Amount spent in this category
  final double spentAmount;

  /// Total budget allocated for this category
  final double totalCategoryBudget;

  /// Color for the filled portion of the progress bar and category dot
  final Color categoryColor;

  const BudgetOverviewBox({
    super.key,
    required this.category,
    required this.spentAmount,
    required this.totalCategoryBudget,
    required this.categoryColor,
  });

  @override
  State<BudgetOverviewBox> createState() => _BudgetOverviewBoxState();
}

class _BudgetOverviewBoxState extends State<BudgetOverviewBox> {
  bool _isExpanded = false;

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // BUDGET OVERVIEW BOX (main card)
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            // Border-radius changes when expanded (flat bottom corners)
            borderRadius: _isExpanded
                ? const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                    bottomLeft: Radius.zero,
                    bottomRight: Radius.zero,
                  )
                : BorderRadius.circular(10),
            border: Border.all(
              color: AppColors.cloudWhite.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // WRAPPER (Category label + amounts)
              _BudgetWrapper(
                category: widget.category,
                spentAmount: widget.spentAmount,
                totalCategoryBudget: widget.totalCategoryBudget,
                categoryColor: widget.categoryColor,
                isExpanded: _isExpanded,
                onToggle: _toggleExpansion,
              ),

              const SizedBox(height: 14),

              // PROGRESS BAR
              _BudgetProgressBar(
                category: widget.category,
                spentAmount: widget.spentAmount,
                totalCategoryBudget: widget.totalCategoryBudget,
                fillColor: widget.categoryColor,
              ),
            ],
          ),
        ),

        // TRANSACTION LIST (animated expand/collapse)
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
          child: _isExpanded
              ? _TransactionList(category: widget.category)
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

/// Wrapper Component
/// Contains Budget Name (left) and Amount Wrapper (right)
/// Layout: space-between, center aligned
class _BudgetWrapper extends StatelessWidget {
  final String category;
  final double spentAmount;
  final double totalCategoryBudget;
  final Color categoryColor;
  final bool isExpanded;
  final VoidCallback onToggle;

  const _BudgetWrapper({
    required this.category,
    required this.spentAmount,
    required this.totalCategoryBudget,
    required this.categoryColor,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 1. BUDGET NAME (left side)
        _BudgetName(category: category, categoryColor: categoryColor),

        // 2. AMOUNT WRAPPER (right side) - tappable to expand
        GestureDetector(
          onTap: onToggle,
          child: _AmountWrapper(
            spentAmount: spentAmount,
            totalCategoryBudget: totalCategoryBudget,
            isExpanded: isExpanded,
          ),
        ),
      ],
    );
  }
}

/// Budget Name Component
/// Contains: Category color dot + Category text
/// Layout: row with 8px gap
class _BudgetName extends StatelessWidget {
  final String category;
  final Color categoryColor;

  const _BudgetName({required this.category, required this.categoryColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 1a. Budget Color Type (10x10 circle)
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: categoryColor,
          ),
        ),

        const SizedBox(width: 8),

        // 1b. Category text
        Text(
          category,
          textAlign: TextAlign.center,
          style: AppTypography.paragraph.copyWith(
            color: AppColors.cloudWhite,
            fontFeatures: const [
              FontFeature.disable('liga'),
              FontFeature.disable('clig'),
            ],
          ),
        ),
      ],
    );
  }
}

/// Amount Wrapper Component
/// Contains: Spent amount text + chevron icon (toggles direction based on expansion)
/// Layout: row with 11px gap
class _AmountWrapper extends StatelessWidget {
  final double spentAmount;
  final double totalCategoryBudget;
  final bool isExpanded;

  const _AmountWrapper({
    required this.spentAmount,
    required this.totalCategoryBudget,
    required this.isExpanded,
  });

  @override
  Widget build(BuildContext context) {
    // Format amounts (remove decimals if whole numbers)
    final spentFormatted = _formatAmount(spentAmount);
    final totalFormatted = _formatAmount(totalCategoryBudget);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 2a. Amount text: "₹$spentAmount of ₹$totalCategoryBudget"
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              // Spent amount (white)
              TextSpan(
                text: '₹$spentFormatted',
                style: AppTypography.paragraph.copyWith(
                  color: AppColors.cloudWhite,
                  fontFeatures: const [
                    FontFeature.disable('liga'),
                    FontFeature.disable('clig'),
                  ],
                ),
              ),
              // "of ₹total" (50% white)
              TextSpan(
                text: ' of ₹$totalFormatted',
                style: AppTypography.paragraph.copyWith(
                  color: AppColors.cloudWhite.withValues(alpha: 0.5),
                  fontFeatures: const [
                    FontFeature.disable('liga'),
                    FontFeature.disable('clig'),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        // 2b. Chevron icon (18x18, 50% opacity) - toggles direction
        Icon(
          isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
          size: 18,
          color: AppColors.cloudWhite.withValues(alpha: 0.5),
        ),
      ],
    );
  }

  /// Format amount in short form (e.g., 8000 → "8k", 60000 → "60k", 1500000 → "15L")
  String _formatAmount(double amount) {
    if (amount >= 100000) {
      return '${(amount / 100000).round()}L';
    } else if (amount >= 1000) {
      return '${(amount / 1000).round()}k';
    }
    return amount.round().toString();
  }
}

/// Progress Bar Component
/// Shows filled bar (spent) + remaining bar (budget - spent)
/// Width is calculated dynamically based on percentage
/// Tapping the filled bar shows a "Progress Bar text overlay"
class _BudgetProgressBar extends StatefulWidget {
  final String category;
  final double spentAmount;
  final double totalCategoryBudget;
  final Color fillColor;

  const _BudgetProgressBar({
    required this.category,
    required this.spentAmount,
    required this.totalCategoryBudget,
    required this.fillColor,
  });

  @override
  State<_BudgetProgressBar> createState() => _BudgetProgressBarState();
}

class _BudgetProgressBarState extends State<_BudgetProgressBar> {
  // Filled bar overlay state
  bool _isFilledOverlayVisible = false;
  OverlayEntry? _filledOverlayEntry;
  final GlobalKey _filledBarKey = GlobalKey();

  // Remaining bar overlay state
  bool _isRemainingOverlayVisible = false;
  OverlayEntry? _remainingOverlayEntry;
  final GlobalKey _remainingBarKey = GlobalKey();

  @override
  void dispose() {
    _hideFilledOverlay();
    _hideRemainingOverlay();
    super.dispose();
  }

  // ===== FILLED BAR OVERLAY =====
  void _toggleFilledOverlay() {
    if (_isFilledOverlayVisible) {
      _hideFilledOverlay();
    } else {
      _hideRemainingOverlay(); // Close other overlay
      _showFilledOverlay();
    }
  }

  void _showFilledOverlay() {
    final RenderBox? renderBox =
        _filledBarKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final Offset position = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    // Calculate percentage for display
    final percentage = widget.totalCategoryBudget > 0
        ? ((widget.spentAmount / widget.totalCategoryBudget) * 100).round()
        : 0;

    _filledOverlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Tap outside to close
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _hideFilledOverlay,
              child: Container(color: Colors.transparent),
            ),
          ),

          // Progress Bar text overlay - centered over middle of filled bar
          Positioned(
            left:
                position.dx +
                (size.width / 2) -
                80, // Center tooltip over bar midpoint (80 = approx half tooltip width)
            top: position.dy - 60, // Position above the bar
            child: _ProgressBarTextOverlay(
              text: 'You spent $percentage% of your\n${widget.category} budget',
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_filledOverlayEntry!);
    setState(() => _isFilledOverlayVisible = true);
  }

  void _hideFilledOverlay() {
    _filledOverlayEntry?.remove();
    _filledOverlayEntry = null;
    if (mounted) {
      setState(() => _isFilledOverlayVisible = false);
    }
  }

  // ===== REMAINING BAR OVERLAY =====
  void _toggleRemainingOverlay() {
    if (_isRemainingOverlayVisible) {
      _hideRemainingOverlay();
    } else {
      _hideFilledOverlay(); // Close other overlay
      _showRemainingOverlay();
    }
  }

  void _showRemainingOverlay() {
    final RenderBox? renderBox =
        _remainingBarKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final Offset position = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    // Calculate remaining amount and percentage
    final remainingAmount = widget.totalCategoryBudget - widget.spentAmount;
    final remainingPercentage = widget.totalCategoryBudget > 0
        ? ((remainingAmount / widget.totalCategoryBudget) * 100).round()
        : 0;

    // Format remaining amount in short form
    final remainingFormatted = _formatAmountShort(remainingAmount);

    _remainingOverlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Tap outside to close
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _hideRemainingOverlay,
              child: Container(color: Colors.transparent),
            ),
          ),

          // Progress Bar text overlay - centered over middle of remaining bar
          Positioned(
            left:
                position.dx +
                (size.width / 2) -
                80, // Center tooltip over bar midpoint
            top: position.dy - 45, // Position above the bar
            child: _ProgressBarTextOverlay(
              text: '₹$remainingFormatted Remaining ($remainingPercentage%)',
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_remainingOverlayEntry!);
    setState(() => _isRemainingOverlayVisible = true);
  }

  void _hideRemainingOverlay() {
    _remainingOverlayEntry?.remove();
    _remainingOverlayEntry = null;
    if (mounted) {
      setState(() => _isRemainingOverlayVisible = false);
    }
  }

  /// Format amount in short form (e.g., 8000 → "8k")
  String _formatAmountShort(double amount) {
    if (amount >= 100000) {
      return '${(amount / 100000).round()}L';
    } else if (amount >= 1000) {
      return '${(amount / 1000).round()}k';
    }
    return amount.round().toString();
  }

  @override
  Widget build(BuildContext context) {
    // Calculate percentage (clamped to 0-100% for visual)
    final percentage = widget.totalCategoryBudget > 0
        ? (widget.spentAmount / widget.totalCategoryBudget).clamp(0.0, 1.0)
        : 0.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Total available width minus the 4px gap
        final totalWidth = constraints.maxWidth;
        const gap = 4.0;

        // Calculate widths based on percentage
        final filledWidth = (totalWidth - gap) * percentage;
        final remainingWidth = (totalWidth - gap) * (1 - percentage);

        return Row(
          children: [
            // Filled Bar (spent amount) - tappable
            if (filledWidth > 0)
              GestureDetector(
                key: _filledBarKey,
                onTap: _toggleFilledOverlay,
                child: Container(
                  width: filledWidth,
                  height: 7,
                  decoration: BoxDecoration(
                    color: widget.fillColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),

            // Gap between bars
            if (filledWidth > 0 && remainingWidth > 0)
              const SizedBox(width: gap),

            // Remaining Bar (budget - spent) - tappable
            if (remainingWidth > 0)
              GestureDetector(
                key: _remainingBarKey,
                onTap: _toggleRemainingOverlay,
                child: Container(
                  width: remainingWidth,
                  height: 7,
                  decoration: BoxDecoration(
                    color: AppColors.cloudWhite.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Progress Bar text overlay
/// A tooltip that appears above the progress bar when tapped.
/// Displays custom text and animates with 300ms ease-in fade
class _ProgressBarTextOverlay extends StatefulWidget {
  final String text; // Text to display in the overlay

  const _ProgressBarTextOverlay({required this.text});

  @override
  State<_ProgressBarTextOverlay> createState() =>
      _ProgressBarTextOverlayState();
}

class _ProgressBarTextOverlayState extends State<_ProgressBarTextOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center, // Center children
        children: [
          // Tooltip container
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.blueDark,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              widget.text,
              textAlign: TextAlign.center,
              style: AppTypography.label4.copyWith(
                color: AppColors.cloudWhite,
                decoration: TextDecoration.none,
                fontFeatures: const [
                  FontFeature.disable('liga'),
                  FontFeature.disable('clig'),
                ],
              ),
            ),
          ),

          // Polygon (triangle pointer) - centered under tooltip
          CustomPaint(
            size: const Size(15, 9),
            painter: _TrianglePainter(color: AppColors.blueDark),
          ),
        ],
      ),
    );
  }
}

// Triangle painter for the tooltip pointer
class _TrianglePainter extends CustomPainter {
  final Color color;

  _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Triangle pointing DOWN (tooltip is above, arrow points to bar below)
    final path = Path()
      ..moveTo(size.width / 2, size.height) // Bottom center point (tip)
      ..lineTo(0, 0) // Top left
      ..lineTo(size.width, 0) // Top right
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// TRANSACTION LIST COMPONENT
// Shown when BudgetOverviewBox is expanded
// ---------------------------------------------------------------------------

/// Transaction List Container
/// Styling:
/// - height: 176px (fixed)
/// - padding: 8px 16px
/// - border-radius: 0 0 10px 10px
/// - border: right 0.5px, bottom 1px, left 0.5px (30% white)
/// - scrollable content
class _TransactionList extends StatelessWidget {
  final String category;

  const _TransactionList({required this.category});

  @override
  Widget build(BuildContext context) {
    // TODO: Query transactions for this category from database
    // For now, show placeholder items
    const placeholderCount = 5; // More items to test scrolling

    return Container(
      height: 176, // Fixed height
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
        border: Border(
          right: BorderSide(
            color: AppColors.cloudWhite.withValues(alpha: 0.3),
            width: 0.5,
          ),
          bottom: BorderSide(
            color: AppColors.cloudWhite.withValues(alpha: 0.3),
            width: 1,
          ),
          left: BorderSide(
            color: AppColors.cloudWhite.withValues(alpha: 0.3),
            width: 0.5,
          ),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            placeholderCount,
            (index) => _TransactionItem(isLast: index == placeholderCount - 1),
          ),
        ),
      ),
    );
  }
}

/// Transaction Item (placeholder)
/// Styling:
/// - height: 56px
/// - padding: 8px 0
/// - gap: 8px
/// - border-bottom: 1px solid rgba(255, 255, 255, 0.20) (except last item)
class _TransactionItem extends StatelessWidget {
  final bool isLast;

  const _TransactionItem({required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: AppColors.cloudWhite.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
      ),
      // TransactionWhite fills available width
      child: const TransactionWhite(
        iconPath: 'assets/icons/actions/Add_light.svg', // TODO: Dynamic icon
        merchantName: 'Merchant Name', // TODO: Dynamic data
        amount: '- ₹4,500', // TODO: Dynamic data
        date: '06 Jul 9:41am', // TODO: Dynamic data
        isBudgetView: true,
      ),
    );
  }
}
