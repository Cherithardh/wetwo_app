import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

// Design System
import '../../Design System/colors.dart';
import '../../Design System/typography.dart';

// Components
import 'components/upcoming_bill.dart';
import 'components/budget_overview.dart';
import 'package:wetwo_app/Components/buttons/icon_button.dart';

// Constants
import 'package:wetwo_app/constants/app_icons.dart';

// Screens
import '../../Profile/profile_screen.dart';
import '../settings/settings_screen.dart';

// ---------------------------------------------------------------------------
// UTILITY FUNCTIONS (shared across all classes in this file)
// ---------------------------------------------------------------------------

/// Formats a number with comma separators (e.g., 12456 → "12,456")
String _formatMoney(double amount) {
  final number = amount.round();
  final str = number.toString();
  final RegExp regex = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
  return str.replaceAllMapped(regex, (m) => '${m[1]},');
}

/// Formats amount in short form (e.g., 20000 → "20k", 1500000 → "15L")
String _formatAmountShort(double amount) {
  if (amount >= 100000) {
    return '${(amount / 100000).round()}L';
  } else if (amount >= 1000) {
    return '${(amount / 1000).round()}k';
  }
  return amount.round().toString();
}

// ---------------------------------------------------------------------------
// 1. PERSONAL HOME SCREEN
// ---------------------------------------------------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final SafeToSpendController controller;
  bool _isShared = false;

  @override
  void initState() {
    super.initState();
    controller = SafeToSpendController(
      totalBalance: 32000,
      reservedSavings: 0,
      emergencyBuffer: 0,
      spendingLimitGoal: 20000,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _toggleMode() {
    setState(() => _isShared = !_isShared);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopNavBar(isShared: _isShared, onToggle: _toggleMode),

              const SizedBox(height: 20), // 20px gap from top bar
              // Dashboard Main
              DashboardMainSection(
                totalBalance: controller.totalBalance,
                isShared: _isShared,
              ),

              // Note: No gap needed here - Transform.translate in _IncomeExpenseStack
              // creates 16px phantom space which provides the visual gap
              // ───────────────────────────────────────────────────────────────
              // SECTION 2: Safe to Spend & Upcoming Bills
              // ───────────────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Safe to Spend
                    const _SafeToSpendComponent(
                      spentAmount: 12456,
                      totalSpendableAmount: 20000,
                    ),

                    const SizedBox(width: 8), // 8px gap between components
                    // Divider line
                    Container(
                      width: 1,
                      height: 118,
                      color: AppColors.fadeWhite.withValues(alpha: 0.5),
                    ),

                    const SizedBox(width: 8), // 8px gap
                    // Upcoming Bills (fills remaining space)
                    Expanded(
                      child: SizedBox(
                        height: 118,
                        child: _UpcomingBillsSection(bills: controller.bills),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Budget Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: _BudgetCard(isShared: _isShared),
              ),

              const SizedBox(height: 12),

              // Transactions
              const _RecentTransactionsList(),

              // Bottom padding for nav bar
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================================================================
//  WIDGETS (Updated to handle isShared)
// ==============================================================================

class _TopNavBar extends StatelessWidget {
  final bool isShared;
  final VoidCallback onToggle;
  const _TopNavBar({required this.isShared, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    // Top Bar: height 56px, padding 6px 16px
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Wrapper: flex row with gap 16px
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Hamburger Menu Icon Button
                AppIconButton(
                  svgIconPath: 'assets/icons/navigation/Hamburger menu.svg',
                  onTap: () {
                    debugPrint('🍔 Hamburger menu tapped!');
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(width: 16),

                // Greeting Text: "Hello, [username]!"
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.15),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    isShared ? "Hello, Arjun & Priya!" : "Hello, Arjun!",
                    key: ValueKey<bool>(isShared),
                    style: AppTypography.heading1.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // User Icon Button (swipe to toggle mode)
          GestureDetector(
            onHorizontalDragEnd: (details) {
              // Swipe left or right to toggle between personal and shared mode
              if ((details.primaryVelocity! < 0 && !isShared) ||
                  (details.primaryVelocity! > 0 && isShared)) {
                onToggle();
              }
            },
            child: AppIconButton(
              svgIconPath: 'assets/icons/ui/User.svg',
              onTap: () {
                debugPrint('👤 User icon tapped!');
                // TODO: ProfileScreen causes freeze - disabled for now
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => const ProfileScreen(),
                //   ),
                // );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DashboardMainSection extends StatelessWidget {
  final double totalBalance;
  final bool isShared;

  const DashboardMainSection({
    super.key,
    required this.totalBalance,
    this.isShared = false,
  });

  @override
  Widget build(BuildContext context) {
    // Main container: padding 0 16px, column, gap 16px
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // "Monthly Pocket" text - Display 1 32 B
          Text(
            isShared ? "Our Pocket" : "Monthly Pocket",
            style: AppTypography.display1.copyWith(color: AppColors.cloudWhite),
          ),

          const SizedBox(height: 16), // gap between title and wrapper
          // Wrapper: flex column, gap 8px, stretch
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Total Balance Wrapper: flex column, align-start, stretch
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // "Total Balance" text - Geist 14px 700
                  Text(
                    "Total Balance",
                    style: TextStyle(
                      color: AppColors.cloudWhite.withValues(alpha: 0.5),
                      fontFamily: "Geist",
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  // Amount text
                  Text(
                    "₹${_formatMoney(totalBalance)}",
                    style: AppTypography.displayNumericals1.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 8,
              ), // gap between Total Balance and Income/Expense
              // Income & Expense box
              _IncomeExpenseStack(
                isShared: isShared,
                incomeAmount: 52000,
                spendingAmount: 40000,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IncomeExpenseStack extends StatefulWidget {
  final bool isShared;
  final double incomeAmount; // e.g., 52000
  final double spendingAmount; // e.g., 19500

  const _IncomeExpenseStack({
    this.isShared = false,
    required this.incomeAmount,
    required this.spendingAmount,
  });

  @override
  State<_IncomeExpenseStack> createState() => _IncomeExpenseStackState();
}

class _IncomeExpenseStackState extends State<_IncomeExpenseStack>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _incomeAnimation;
  late Animation<double> _spendingAnimation;

  // Calculate spending ratio: spending / income (capped at 1.0)
  double get _spendingRatio {
    if (widget.incomeAmount <= 0) return 0;
    return (widget.spendingAmount / widget.incomeAmount).clamp(0.0, 1.0);
  }

  @override
  void initState() {
    super.initState();

    // Controller runs for 1 second with smooth easing
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this, // SingleTickerProviderStateMixin provides vsync
    );

    // Income box animation: 0% → 100% width with smooth deceleration
    _incomeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutQuart, // Starts fast, slows down at end
      ),
    );

    // Same animation for spending
    _spendingAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart));

    // Start animation when widget appears
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showIncomeDetails(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: AppColors.onyx.withValues(alpha: 0.4),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: const _IncomeSourceModal(),
      ),
    );
  }

  void _showSpendingDetails(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.4),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: const _SpendingBreakdownModal(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Full width of parent (Income box uses this)
        final fullWidth = constraints.maxWidth;
        // Spending box width based on ratio: (spending / income) * fullWidth
        final spendingWidth = fullWidth * _spendingRatio;

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            // Overlap constant - the only design-specified value
            const overlap = 16.0;

            // Build Income box (sizes itself based on content)
            final incomeBox = GestureDetector(
              onTap: () => _showIncomeDetails(context),
              child: Container(
                width: fullWidth,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.onyx,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Stack(
                  children: [
                    // Animated fill background
                    Positioned.fill(
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: _incomeAnimation.value,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF57575B),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: SvgPicture.asset(
                            'assets/illustrations/Income box wave texture.svg',
                            fit: BoxFit.cover,
                            alignment: Alignment.centerLeft,
                          ),
                        ),
                      ),
                    ),
                    // Content - drives box height
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.isShared ? "Combined Income" : "Income",
                            style: AppTypography.label1.copyWith(
                              color: AppColors.cloudWhite,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Text(
                              "₹${_formatMoney(widget.incomeAmount)}",
                              style: AppTypography.label1.copyWith(
                                color: AppColors.cloudWhite,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );

            // Build Spending box (sizes itself based on content)
            final spendingBox = GestureDetector(
              onTap: () => _showSpendingDetails(context),
              child: Container(
                width: spendingWidth,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.onyx,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Stack(
                  children: [
                    // Animated fill background
                    Positioned.fill(
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: _spendingAnimation.value,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.turkishOrange,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    // Content - drives box height
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.isShared ? "Household Spending" : "Spending",
                            style: AppTypography.label1.copyWith(
                              color: AppColors.cloudWhite,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Text(
                              "₹${_formatMoney(widget.spendingAmount)}",
                              style: AppTypography.label1.copyWith(
                                color: AppColors.cloudWhite,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );

            // Column with overlap via Transform + negative margin simulation
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                incomeBox,
                // Spending box overlaps income by moving up
                Transform.translate(
                  offset: const Offset(0, -overlap),
                  child: Padding(
                    // Negative space to reduce layout height
                    padding: const EdgeInsets.only(bottom: 0),
                    child: spendingBox,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _BudgetCard extends StatefulWidget {
  final bool isShared;
  const _BudgetCard({this.isShared = false});

  @override
  State<_BudgetCard> createState() => _BudgetCardState();
}

class _BudgetCardState extends State<_BudgetCard> {
  static const List<String> _monthNames = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  late String _selectedMonth;
  late List<String> _months;
  bool _isMonthExpanded = false;
  OverlayEntry? _monthOverlay;
  final GlobalKey _monthButtonKey = GlobalKey();
  final GlobalKey _menuButtonKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _initializeMonths();
  }

  void _initializeMonths() {
    final now = DateTime.now();
    final currentMonthIndex = now.month - 1; // 0-indexed
    final currentYear = now.year;
    final lastYear = currentYear - 1;

    // Current month is the selected month
    _selectedMonth = _monthNames[currentMonthIndex];

    // Previous months (most recent first, excluding current)
    _months = [];

    // Add previous months of current year (full names)
    for (int i = currentMonthIndex - 1; i >= 0; i--) {
      _months.add(_monthNames[i]);
    }

    // Add last 3 months from previous year (short form with year)
    // Start from December and go backwards, only add 3 months
    int addedCount = 0;
    for (int i = 11; i > currentMonthIndex && addedCount < 3; i--) {
      final shortMonth = _monthNames[i].substring(0, 3); // "Dec", "Nov", etc.
      _months.add('$shortMonth $lastYear');
      addedCount++;
    }
  }

  void _toggleMonthDropdown() {
    if (_isMonthExpanded) {
      _hideMonthDropdown();
    } else {
      _showMonthDropdown();
    }
  }

  void _showMonthDropdown() {
    final RenderBox button =
        _monthButtonKey.currentContext!.findRenderObject() as RenderBox;
    final Offset buttonPosition = button.localToGlobal(Offset.zero);

    _monthOverlay = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Tap outside to close
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _hideMonthDropdown,
              child: Container(color: Colors.transparent),
            ),
          ),
          // Dropdown
          Positioned(
            top: buttonPosition.dy + 32,
            left: buttonPosition.dx,
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: 83,
                decoration: BoxDecoration(
                  color: AppColors.darkGrey,
                  border: Border(
                    left: BorderSide(
                      color: AppColors.cloudWhite.withValues(alpha: 0.3),
                    ),
                    right: BorderSide(
                      color: AppColors.cloudWhite.withValues(alpha: 0.3),
                    ),
                    bottom: BorderSide(
                      color: AppColors.cloudWhite.withValues(alpha: 0.3),
                    ),
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(6),
                    bottomRight: Radius.circular(6),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: _months
                      .where((m) => m != _selectedMonth)
                      .map(
                        (month) => GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            setState(() => _selectedMonth = month);
                            _hideMonthDropdown();
                          },
                          child: Container(
                            height: 32,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: AppColors.cloudWhite.withValues(
                                    alpha: 0.15,
                                  ),
                                ),
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              month,
                              style: TextStyle(
                                color: AppColors.cloudWhite.withValues(
                                  alpha: 0.8,
                                ),
                                fontFamily: "Geist",
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_monthOverlay!);
    setState(() => _isMonthExpanded = true);
  }

  void _hideMonthDropdown() {
    _monthOverlay?.remove();
    _monthOverlay = null;
    setState(() => _isMonthExpanded = false);
  }

  void _showBudgetMenu(BuildContext context) {
    final RenderBox? button =
        _menuButtonKey.currentContext?.findRenderObject() as RenderBox?;
    if (button == null) return;

    final RenderBox overlay =
        Navigator.of(context).overlay!.context.findRenderObject() as RenderBox;
    final Offset position = button.localToGlobal(
      Offset.zero,
      ancestor: overlay,
    );

    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => Stack(
        children: [
          // Tap outside to close
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(color: Colors.transparent),
            ),
          ),

          // Budget Menu Container
          Positioned(
            top: position.dy - 41,
            right: 32,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: 186,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.onyx.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. EDIT BUDGET OPTION
                        _BudgetMenuItem(
                          iconPath: 'assets/icons/actions/Pencil.svg',
                          label: 'Edit Budget',
                          onTap: () {
                            Navigator.pop(context);
                            _showManageBudgetsSheet(context);
                          },
                        ),

                        const SizedBox(height: 12),

                        // 2. ADD BUDGET OPTION
                        _BudgetMenuItem(
                          iconPath: 'assets/icons/actions/Add_light.svg',
                          iconSize: 16,
                          label: 'Add Budget',
                          onTap: () {
                            Navigator.pop(context);
                            _showAddBudgetSheet(context);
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
  }

  void _showAddBudgetSheet(BuildContext context) {
    String selectedFrequency = "Monthly";
    bool isFrequencyExpanded = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFFF3F3F7),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Add a Budget",
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Geist",
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        height: 1.0,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                //Category field
                Container(
                  height: 53,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        "Category",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "Geist",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          textAlign: TextAlign.right,
                          decoration: const InputDecoration(
                            hintText: "Shopping",
                            hintStyle: TextStyle(
                              color: Color(0xFF8E8E93),
                              fontFamily: "Geist",
                              fontSize: 16,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: const TextStyle(
                            color: Colors.black,
                            fontFamily: "Geist",
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Limit field
                Container(
                  height: 53,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        "Limit",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "Geist",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          textAlign: TextAlign.right,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "₹4,000",
                            hintStyle: TextStyle(
                              color: Color(0xFF8E8E93),
                              fontFamily: "Geist",
                              fontSize: 16,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: const TextStyle(
                            color: Colors.black,
                            fontFamily: "Geist",
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Frequency field
                Container(
                  height: 53,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Frequency",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "Geist",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isFrequencyExpanded = !isFrequencyExpanded;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xE52F2D2B),
                            borderRadius: BorderRadius.circular(5.6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                selectedFrequency,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Geist",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Transform.rotate(
                                angle: isFrequencyExpanded ? 1.5708 : 0,
                                child: const Icon(
                                  Icons.chevron_right,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Frequency dropdown
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: Column(
                    children: [
                      if (isFrequencyExpanded) const SizedBox(height: 16),
                      if (isFrequencyExpanded)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFE5E5EA)),
                          ),
                          child: Column(
                            children: [
                              _buildFrequencyOption(
                                context,
                                "Monthly",
                                selectedFrequency == "Monthly",
                                () {
                                  setState(() {
                                    selectedFrequency = "Monthly";
                                    isFrequencyExpanded = false;
                                  });
                                },
                              ),
                              const Divider(
                                height: 1,
                                color: Color(0xFFE5E5EA),
                              ),
                              _buildFrequencyOption(
                                context,
                                "Yearly",
                                selectedFrequency == "Yearly",
                                () {
                                  setState(() {
                                    selectedFrequency = "Yearly";
                                    isFrequencyExpanded = false;
                                  });
                                },
                              ),
                              const Divider(
                                height: 1,
                                color: Color(0xFFE5E5EA),
                              ),
                              _buildFrequencyOption(
                                context,
                                "Custom",
                                selectedFrequency == "Custom",
                                () {
                                  setState(() {
                                    selectedFrequency = "Custom";
                                    isFrequencyExpanded = false;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 158,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: const Color(0x33010101)),
                          ),
                          child: const Center(
                            child: Text(
                              "Cancel",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontFamily: "Geist",
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Container(
                      width: 180,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: const Color(0xFF010101),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Center(
                            child: Text(
                              "Create Budget",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Geist",
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFrequencyOption(
    BuildContext context,
    String label,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : const Color(0xFF8E8E93),
                fontFamily: "Helvetica Neue",
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 22 / 16,
                letterSpacing: 0.32,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showManageBudgetsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFFF3F3F7),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Manage Budgets",
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Geist",
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        height: 1.0,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Budget item 1 - Childcare
                _buildBudgetEditItem(
                  context: context,
                  color: Colors.blue,
                  category: "Childcare",
                  amount: "₹60,000",
                ),
                const SizedBox(height: 16),
                // Budget item 2 - Shopping
                _buildBudgetEditItem(
                  context: context,
                  color: Colors.orange,
                  category: "Shopping",
                  amount: "₹20,000",
                ),
                const SizedBox(height: 28),
                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 158,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: const Color(0x33010101)),
                          ),
                          child: const Center(
                            child: Text(
                              "Reset",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontFamily: "Geist",
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Container(
                      width: 180,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: const Color(0xFF010101),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Center(
                            child: Text(
                              "Save Budget",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Geist",
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBudgetEditItem({
    required BuildContext context,
    required Color color,
    required String category,
    required String amount,
  }) {
    String selectedFrequency = "Monthly";
    bool isExpanded = false;

    return StatefulBuilder(
      builder: (context, setState) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          children: [
            // Category and amount row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      category,
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Text(
                  amount,
                  style: const TextStyle(
                    color: Colors.black,
                    fontFamily: "Geist",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Frequency row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Frequency",
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: "Geist",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isExpanded = !isExpanded;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xE52F2D2B),
                      borderRadius: BorderRadius.circular(5.6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          selectedFrequency,
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: "Geist",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Transform.rotate(
                          angle: isExpanded ? 1.5708 : 0,
                          child: const Icon(
                            Icons.chevron_right,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Frequency dropdown
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: Column(
                children: [
                  if (isExpanded) const SizedBox(height: 16),
                  if (isExpanded)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE5E5EA)),
                      ),
                      child: Column(
                        children: [
                          _buildFrequencyOption(
                            context,
                            "Monthly",
                            selectedFrequency == "Monthly",
                            () {
                              setState(() {
                                selectedFrequency = "Monthly";
                                isExpanded = false;
                              });
                            },
                          ),
                          const Divider(height: 1, color: Color(0xFFE5E5EA)),
                          _buildFrequencyOption(
                            context,
                            "Yearly",
                            selectedFrequency == "Yearly",
                            () {
                              setState(() {
                                selectedFrequency = "Yearly";
                                isExpanded = false;
                              });
                            },
                          ),
                          const Divider(height: 1, color: Color(0xFFE5E5EA)),
                          _buildFrequencyOption(
                            context,
                            "Custom",
                            selectedFrequency == "Custom",
                            () {
                              setState(() {
                                selectedFrequency = "Custom";
                                isExpanded = false;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Delete button
            GestureDetector(
              onTap: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Delete Budget",
                    style: TextStyle(
                      color: Color(0xFF010101),
                      fontFamily: "Geist",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.delete_outline,
                    color: Color(0xFFFF6134),
                    size: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.darkGrey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          // ─────────────────────────────────────────────────────────────────
          // TOP LABEL
          // Contains: Title ("Your Budget" / "Household Budget") + 3-dot menu
          // ─────────────────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.cloudWhite.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Title Text
                Text(
                  widget.isShared ? "Household Budget" : "Your Budget",
                  style: AppTypography.heading3.copyWith(
                    color: AppColors.cloudWhite,
                    fontFeatures: const [
                      FontFeature.disable('liga'),
                      FontFeature.disable('clig'),
                    ],
                  ),
                ),

                // 3-Dot Menu Button
                GestureDetector(
                  key: _menuButtonKey,
                  onTap: () => _showBudgetMenu(context),
                  child: Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      'assets/icons/actions/3 Dots Vertical Icon.svg',
                      width: 24,
                      height: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // MONTH SELECTOR DROPDOWN
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                key: _monthButtonKey,
                onTap: _toggleMonthDropdown,
                child: Container(
                  width: 83,
                  height: 32,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.cloudWhite.withValues(alpha: 0.3),
                    ),
                    borderRadius: _isMonthExpanded
                        ? const BorderRadius.only(
                            topLeft: Radius.circular(6),
                            topRight: Radius.circular(6),
                          )
                        : BorderRadius.circular(6),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Selected Month Text
                      Flexible(
                        child: Text(
                          _selectedMonth,
                          style: TextStyle(
                            color: AppColors.cloudWhite.withValues(alpha: 0.7),
                            fontFamily: "Geist",
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),

                      const SizedBox(width: 4),

                      // Chevron Icon (rotates when expanded)
                      AnimatedRotation(
                        turns: _isMonthExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 300),
                        child: const Icon(
                          Icons.keyboard_arrow_down,
                          color: AppColors.cloudWhite,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // BUDGET GAUGE
          // Semi-circular gauge showing percentage spent with center text
          Builder(
            builder: (context) {
              // Dynamic budget values (TODO: Replace with actual data)
              const double spentAmount = 5600;
              const double totalBudget = 10000;

              // Calculate percentage
              final percentage = totalBudget > 0
                  ? spentAmount / totalBudget
                  : 0.0;
              final isOverspent = percentage > 1.0;
              final displayPercentage = (percentage * 100).round();

              // Format amounts for display
              final spentFormatted =
                  '₹${spentAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
              final budgetFormatted =
                  '₹${totalBudget.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';

              // Text color: red if overspent
              final textColor = isOverspent
                  ? AppColors.red
                  : AppColors.cloudWhite;

              return SizedBox(
                width: 214,
                height: 169,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Gauge Arc (CustomPaint)
                    CustomPaint(
                      size: const Size(214, 169),
                      painter: _BudgetGaugePainter(
                        percentage: percentage,
                        isOverspent: isOverspent,
                      ),
                    ),

                    // Center Text (Percentage, Spent, Budget)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 10),

                        // Percentage
                        Text(
                          '$displayPercentage%',
                          textAlign: TextAlign.center,
                          style: AppTypography.label1.copyWith(
                            color: AppColors.cloudWhite,
                            fontFeatures: const [
                              FontFeature.disable('liga'),
                              FontFeature.disable('clig'),
                            ],
                          ),
                        ),

                        const SizedBox(height: 2),

                        // Spent Amount
                        Text(
                          spentFormatted,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Helvetica Neue',
                            fontSize: 26,
                            fontWeight: FontWeight.w500,
                            color: textColor,
                            fontFeatures: const [
                              FontFeature.disable('liga'),
                              FontFeature.disable('clig'),
                            ],
                          ),
                        ),

                        const SizedBox(height: 2),

                        // Total Budget
                        Text(
                          'budget: $budgetFormatted',
                          textAlign: TextAlign.center,
                          style: AppTypography.label2.copyWith(
                            color: AppColors.cloudWhite.withValues(alpha: 0.5),
                            fontFeatures: const [
                              FontFeature.disable('liga'),
                              FontFeature.disable('clig'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          // BUDGET CATEGORY ITEMS
          // List of spending categories with progress bars
          // TODO: Add expansion/subItems support to BudgetOverviewBox
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                // Category 1: Childcare
                BudgetOverviewBox(
                  category: "Childcare",
                  spentAmount: 8000,
                  totalCategoryBudget: 60000,
                  categoryColor: Colors.blue,
                ),

                SizedBox(height: 10),

                // Category 2: Shopping
                BudgetOverviewBox(
                  category: "Shopping",
                  spentAmount: 4000,
                  totalCategoryBudget: 20000,
                  categoryColor: Color(0xFFFF6134),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HELPER COMPONENTS (Unchanged Logic, just ensuring they are present)
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// SAFE TO SPEND COMPONENT
// Shows remaining budget with semi-circle gauge
// ---------------------------------------------------------------------------
class _SafeToSpendComponent extends StatelessWidget {
  /// Amount already spent
  final double spentAmount;

  /// Total spendable amount (STS limit)
  final double totalSpendableAmount;

  const _SafeToSpendComponent({
    required this.spentAmount,
    required this.totalSpendableAmount,
  });

  // TODO: Implement STS calculation formula
  // STS = Income - Fixed Expenses - Savings Goals - Bills
  // The percentage should reflect how much of the budget has been used

  /// Percentage of budget used (0.0 to 1.0)
  double get _usagePercentage {
    if (totalSpendableAmount <= 0) return 0;
    // Removed clamp to allow exceeding 100% per request
    return (spentAmount / totalSpendableAmount);
  }

  void _showSafeToSpendDetails(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.4),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: const _SafeToSpendModal(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Check if overspent for text color
    final bool isOverSpent = _usagePercentage > 1.0;
    // Clamp to 1.0 (100%) for visual gauge/pointer limits
    final double clampedPercentage = isOverSpent ? 1.0 : _usagePercentage;

    return GestureDetector(
      onTap: () => _showSafeToSpendDetails(context),
      child: SizedBox(
        width: 145,
        height: 118,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─────────────────────────────────────────────────────────────────
            // 1. Title: "Safe to Spend"
            // ─────────────────────────────────────────────────────────────────
            Text(
              "Safe to Spend",
              style: AppTypography.label2.copyWith(
                color: AppColors.fadeWhite.withValues(alpha: 0.7),
              ),
            ),

            // ─────────────────────────────────────────────────────────────────
            // 2. Semi-circle Gauge (126x126, centered in available space)
            // ─────────────────────────────────────────────────────────────────
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 126,
                  height: 63, // Half of 126 for semi-circle
                  child: Builder(
                    builder: (context) {
                      // Calculate pointer position constants
                      // Radius = 4.0 (Small radius to sit at the bottom center pivot)
                      // Anchored at bottom-center of gauge
                      const double r = 4.0;
                      const double cx = 63.0;
                      const double cy = 63.0;

                      // Calculate Angle based on CLAMPED usage (max 100%)
                      final double angle = pi + (pi * clampedPercentage);

                      final double dx = cx + r * cos(angle);
                      final double dy = cy + r * sin(angle);

                      return Stack(
                        alignment: Alignment.bottomCenter,
                        // Allow pointer to overlap slightly if needed
                        clipBehavior: Clip.none,
                        children: [
                          // Full Gauge
                          CustomPaint(
                            size: const Size(126, 63),
                            painter: _ArcGaugePainter(
                              percentage: clampedPercentage, // Clamped to 100%
                              isOverSpent: isOverSpent,
                            ),
                            child: const SizedBox(width: 126, height: 63),
                          ),
                          // Pointer (SVG Vector)
                          Positioned(
                            left: dx - 5.5, // Center the 11px width
                            top: dy - 6, // Center the 12px height
                            child: Transform.rotate(
                              angle:
                                  angle +
                                  1.0, // Rotated CCW to point towards filled gauge
                              child: CustomPaint(
                                size: const Size(11, 12),
                                painter: _PointerArrowPainter(),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),

            // ─────────────────────────────────────────────────────────────────
            // 3. Amount Row: "₹12,456/20k   62%"
            // ─────────────────────────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Spent / Total
                RichText(
                  text: TextSpan(
                    children: [
                      // Spent amount (full opacity)
                      TextSpan(
                        text: '₹${_formatMoney(spentAmount)}',
                        style: AppTypography.label2.copyWith(
                          // Red if overspent, otherwise default white
                          color: isOverSpent
                              ? AppColors.red
                              : AppColors.fadeWhite,
                        ),
                      ),
                      // Separator
                      TextSpan(
                        text: '/',
                        style: AppTypography.label2.copyWith(
                          color: AppColors.fadeWhite.withValues(alpha: 0.5),
                        ),
                      ),
                      // Total (50% opacity)
                      TextSpan(
                        text: _formatAmountShort(totalSpendableAmount),
                        style: AppTypography.label2.copyWith(
                          color: AppColors.cloudWhite.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                // Percentage (12px / label3)
                Text(
                  '${(_usagePercentage * 100).round()}%',
                  style: AppTypography.label3.copyWith(
                    // Red if overspent, otherwise faded white
                    color: AppColors.fadeWhite.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ArcGaugePainter extends CustomPainter {
  final double percentage;
  final bool isOverSpent;
  _ArcGaugePainter({required this.percentage, required this.isOverSpent});

  @override
  void paint(Canvas canvas, Size size) {
    // -------------------------------------------------------------------------
    // 1. Draw Gradient Shade (SVG Path)
    // -------------------------------------------------------------------------
    // REMOVED as per user request (too chaotic/not subtle).
    // The code block for shade path construction, clipping, and drawing is deleted.

    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2; // 63.0

    // -------------------------------------------------------------------------
    // 2. Draw Track (Full Gauge) - White 30%
    // -------------------------------------------------------------------------
    // width: 126px, height: 126px (circle), so radius = 63.
    // Our canvas is 126x63.
    const double strokeWidth = 9.0;
    const double offset = strokeWidth / 2;
    final trackPaint = Paint()
      ..color = AppColors.cloudWhite.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Draw background track (full semi-circle)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - offset),
      pi, //start angle
      pi, // sweep angle
      false, //dont connect to center
      trackPaint,
    );

    // -------------------------------------------------------------------------
    // 3. Draw Filled Gauge - White 100%
    // -------------------------------------------------------------------------
    final fillPaint = Paint()
      ..color = isOverSpent ? AppColors.red : AppColors.cloudWhite
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - offset),
      pi, //start angle
      pi * percentage, // sweep angle
      false, //dont connect to center
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ArcGaugePainter oldDelegate) {
    return oldDelegate.percentage != percentage;
  }
}

/// Custom painter to draw the pointer arrow for the STS gauge
class _PointerArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.cloudWhite
      ..style = PaintingStyle.fill;

    // Original SVG paper airplane pointer design
    // The SVG path points towards upper-right by default
    final path = Path();
    final w = size.width;
    final h = size.height;

    // Scale factors to fit the 11x12 viewBox into size
    final sx = w / 11;
    final sy = h / 12;

    // Original SVG path translated to Flutter Path
    path.moveTo(10.3971 * sx, 0.71368 * sy);
    path.lineTo(8.71342 * sx, 10.6744 * sy);
    path.cubicTo(
      8.62158 * sx,
      11.2177 * sy,
      7.91414 * sx,
      11.3713 * sy,
      7.60544 * sx,
      10.9149 * sy,
    );
    path.lineTo(5.04214 * sx, 7.12519 * sy);
    path.cubicTo(
      4.96811 * sx,
      7.01573 * sy,
      4.86053 * sx,
      6.9332 * sy,
      4.73562 * sx,
      6.89006 * sy,
    );
    path.lineTo(0.41131 * sx, 5.39637 * sy);
    path.cubicTo(
      -0.109492 * sx,
      5.21648 * sy,
      -0.144512 * sx,
      4.49355 * sy,
      0.35643 * sx,
      4.26408 * sy,
    );
    path.lineTo(9.54085 * sx, 0.0566787 * sy);
    path.cubicTo(
      9.98661 * sx,
      -0.147509 * sy,
      10.4789 * sx,
      0.23025 * sy,
      10.3971 * sx,
      0.71368 * sy,
    );
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// TODO: Implement dynamic bill logo assignment using MerchantIconHelper.
// See: Implementation Plans/Implementation Plan (Bill Logo).md
class _UpcomingBillsSection extends StatelessWidget {
  final List<Bill> bills;
  const _UpcomingBillsSection({required this.bills});

  String _monthName(int m) => [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ][m - 1];

  void _showBillDetail(BuildContext context, Bill bill) {
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => GestureDetector(
        onTap: () => Navigator.pop(context),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            color: Colors.black.withValues(alpha: 0.3),
            child: Center(
              child: GestureDetector(
                onTap: () {}, // Prevent tap from closing dialog
                child: _HomeBillCard(bill: bill, monthName: _monthName),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayBills = bills.isEmpty
        ? [
            Bill(
              name: "Adobe",
              dueDate: DateTime.now().add(const Duration(days: 2)),
              amount: 2400,
              iconPath: 'assets/icons/merchants/adobe.svg',
            ),
            Bill(
              name: "Spotify",
              dueDate: DateTime.now().add(const Duration(days: 5)),
              amount: 119,
              iconPath: 'assets/icons/merchants/Spotify.svg',
            ),
            Bill(
              name: "Gym",
              dueDate: DateTime.now().add(const Duration(days: 8)),
              amount: 1500,
              icon: Icons.fitness_center,
            ),
            Bill(
              name: "Internet",
              dueDate: DateTime.now().add(const Duration(days: 12)),
              amount: 999,
              icon: Icons.wifi,
            ),
          ]
        : bills;
    // Filter bills for the next 7 days (inclusive)
    final now = DateTime.now();
    // Normalize today to start of day for comparison
    final todayStart = DateTime(now.year, now.month, now.day);
    final nextWeek = todayStart.add(const Duration(days: 7));

    // Filter and Sort
    final upcomingBills = displayBills.where((bill) {
      // Normalize bill date to simple date part comparison if needed,
      // but assuming bill.dueDate is reasonable
      return bill.dueDate.isAfter(
            todayStart.subtract(const Duration(seconds: 1)),
          ) &&
          bill.dueDate.isBefore(nextWeek.add(const Duration(days: 1)));
    }).toList()..sort((a, b) => a.dueDate.compareTo(b.dueDate));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Upcoming Bills",
          style: AppTypography.label2.copyWith(
            color: AppColors.fadeWhite.withValues(alpha: 0.70),
            fontFeatures: const [
              FontFeature.disable('liga'),
              FontFeature.disable('clig'),
            ],
          ),
        ),
        const SizedBox(height: 20), // Gap 20px
        SizedBox(
          height: 56,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: upcomingBills.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final bill = upcomingBills[index];
              return GestureDetector(
                onTap: () => _showBillDetail(context, bill),
                child: UpcomingBill(
                  billName: bill.name,
                  dueDate:
                      "${bill.dueDate.day} ${_monthName(bill.dueDate.month)}",
                  logoPath:
                      bill.iconPath ??
                      'assets/icons/merchants/netflix.svg', // Fallback or handle IconData if needed
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Bill Card for Home Screen (matching bills_screen style)
class _HomeBillCard extends StatefulWidget {
  final Bill bill;
  final String Function(int) monthName;

  const _HomeBillCard({required this.bill, required this.monthName});

  @override
  State<_HomeBillCard> createState() => _HomeBillCardState();
}

class _HomeBillCardState extends State<_HomeBillCard> {
  bool? _isPaid;
  final GlobalKey _billMenuKey = GlobalKey();

  void _showBillMenu(BuildContext context) {
    final RenderBox? button =
        _billMenuKey.currentContext?.findRenderObject() as RenderBox?;
    if (button == null) return;

    final RenderBox overlay =
        Navigator.of(context).overlay!.context.findRenderObject() as RenderBox;
    final Offset position = button.localToGlobal(
      Offset.zero,
      ancestor: overlay,
    );

    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(color: Colors.transparent),
            ),
          ),
          Positioned(
            top: position.dy + button.size.height - 60,
            left: position.dx + button.size.width - 155,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(23.2),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: 150,
                    height:
                        123, // Adjusted slightly to prevent rounding overflow
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9.28,
                      vertical: 12.37,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(23.2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withValues(alpha: 0.08),
                          blurRadius: 0,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _buildMenuOption(
                          context,
                          icon: Icons.edit_outlined,
                          label: "Edit Bill",
                          onTap: () {
                            Navigator.pop(context);
                            _showEditBillSheet(context);
                          },
                          isTop: true,
                        ),
                        const SizedBox(height: 9.28), // Gap: 9.28px
                        _buildMenuOption(
                          context,
                          icon: Icons.delete_outline,
                          label: "Delete Bill",
                          color: const Color(0xFFFF481F),
                          onTap: () {
                            Navigator.pop(context);
                            _deleteBill(context);
                          },
                        ),
                        const SizedBox(height: 9.28), // Gap: 9.28px
                        _buildMenuOption(
                          context,
                          icon: Icons.notifications_none_outlined,
                          label: "Set Reminder",
                          onTap: () {
                            Navigator.pop(context);
                            _showSetReminderModal(context);
                          },
                          isBottom: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ), // Close Positioned
        ],
      ),
    );
  }

  Widget _buildMenuOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
    bool isTop = false,
    bool isBottom = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 131.44329833984375,
        height: 26.288660049438477,
        child: Row(
          children: [
            Icon(
              icon,
              color: color ?? Colors.white.withValues(alpha: 0.8),
              size: 16,
            ),
            const SizedBox(width: 12), // Increased gap to nudge text right
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontFamily: "Geist",
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditBillSheet(BuildContext context) {
    DateTime selectedDate = widget.bill.dueDate;
    final TextEditingController nameController = TextEditingController(
      text: widget.bill.name,
    );
    final TextEditingController amountController = TextEditingController(
      text: widget.bill.amount.toInt().toString(),
    );
    final GlobalKey dateFieldKey = GlobalKey();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFFF3F3F7),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Edit Bill",
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Geist",
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                // Name
                Container(
                  height: 53,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Bill Name",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "Geist",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: nameController,
                          textAlign: TextAlign.end,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: const TextStyle(
                            color: Color(0xFF8E8E93),
                            fontFamily: "Geist",
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Amount
                Container(
                  height: 53,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Amount",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "Geist",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: amountController,
                          textAlign: TextAlign.end,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            prefixText: "₹",
                            prefixStyle: TextStyle(
                              color: Color(0xFF8E8E93),
                              fontFamily: "Geist",
                              fontSize: 16,
                            ),
                          ),
                          style: const TextStyle(
                            color: Color(0xFF8E8E93),
                            fontFamily: "Geist",
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Date Row (Tap to show picker)
                GestureDetector(
                  key: dateFieldKey,
                  onTap: () async {
                    final RenderBox renderBox =
                        dateFieldKey.currentContext!.findRenderObject()
                            as RenderBox;
                    final Offset offset = renderBox.localToGlobal(Offset.zero);
                    final Size size = renderBox.size;
                    final double pickerHeight = 213.0; // User spec
                    final double pickerWidth = 297.0; // User spec

                    // Calculate position: Above the field, right-aligned with the field
                    final double top =
                        offset.dy -
                        pickerHeight -
                        55; // Reverted back to 55px offset
                    final double left = offset.dx + size.width - pickerWidth;

                    await showDialog(
                      context: context,
                      barrierColor:
                          Colors.transparent, // Allow user to see context
                      builder: (context) => Stack(
                        children: [
                          Positioned(
                            top: top,
                            left: left,
                            child: Material(
                              color: Colors.transparent,
                              child: Container(
                                width: pickerWidth,
                                height: pickerHeight,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 18,
                                ), // User spec
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(
                                    13,
                                  ), // User spec
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.1,
                                      ),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: CupertinoTheme(
                                  data: CupertinoThemeData(
                                    textTheme: CupertinoTextThemeData(
                                      dateTimePickerTextStyle: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                  child: CupertinoDatePicker(
                                    mode: CupertinoDatePickerMode.date,
                                    initialDateTime: selectedDate,
                                    onDateTimeChanged: (date) {
                                      setState(() => selectedDate = date);
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  child: _buildField(
                    "Date",
                    "${selectedDate.day} ${widget.monthName(selectedDate.month)}",
                  ),
                ),
                const SizedBox(height: 28),
                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(17),
                            border: Border.all(
                              color: Colors.black.withValues(alpha: 0.1),
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              "Reset",
                              style: TextStyle(
                                color: Colors.black,
                                fontFamily: "Geist",
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          // Update logic with new values would go here
                          Navigator.pop(context);
                          _showToast(
                            context,
                            message: "Bill Updated",
                            icon: Icons.check_circle_outline,
                          );
                        },
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(17),
                          ),
                          child: const Center(
                            child: Text(
                              "Save Bill",
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Geist",
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, String value) {
    return Container(
      height: 53,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.black,
              fontFamily: "Geist",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF8E8E93),
              fontFamily: "Geist",
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  void _showSetReminderModal(BuildContext context) {
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.4),
      builder: (context) => Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 361,
            height: 385,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F3F7),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Set Reminder",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "Geist",
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: CupertinoTheme(
                    data: CupertinoThemeData(
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      initialDateTime: selectedDate,
                      onDateTimeChanged: (DateTime newDate) {
                        selectedDate = newDate;
                      },
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            height: 34,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                color: Colors.black.withValues(alpha: 0.1),
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                "Cancel",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: "Geist",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            // Close current (Date) modal and open Time modal
                            Navigator.pop(context);
                            _showSetReminderTimeModal(context, selectedDate);
                          },
                          child: Container(
                            height: 34,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: const Center(
                              child: Text(
                                "Set Time",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Geist",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSetReminderTimeModal(BuildContext context, DateTime date) {
    DateTime selectedTime = DateTime.now();

    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.4),
      builder: (context) => Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 361,
            height: 385,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F3F7),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Set Reminder",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "Geist",
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: CupertinoTheme(
                    data: CupertinoThemeData(
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.time,
                      initialDateTime: selectedTime,
                      onDateTimeChanged: (DateTime newTime) {
                        selectedTime = newTime;
                      },
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            height: 34,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                color: Colors.black.withValues(alpha: 0.1),
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                "Cancel",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: "Geist",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                            _showToast(
                              context,
                              message: "Reminder Set",
                              icon: Icons.notifications_active_outlined,
                            );
                          },
                          child: Container(
                            height: 34,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: const Center(
                              child: Text(
                                "Set Reminder",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Geist",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showToast(
    BuildContext context, {
    required String message,
    required IconData icon,
    Color? iconColor,
  }) {
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 50,
        left: 0,
        right: 0,
        child: Center(
          child: Material(
            color: Colors.transparent,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(
                  width: 361,
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.0),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.15),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icon,
                        color: iconColor ?? const Color(0xFFFF481F),
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        message,
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: "Geist",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 3), () => entry.remove());
  }

  void _deleteBill(BuildContext context) {
    _showToast(context, message: "Bill Deleted", icon: Icons.delete_outline);
  }

  @override
  Widget build(BuildContext context) {
    final String formattedDate =
        "${widget.bill.dueDate.day} ${widget.monthName(widget.bill.dueDate.month)}";

    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40), // Border Radius: 40px
        child: BackdropFilter(
          // Background blur: 20px (sigmaX/Y)
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            width: 258, // Fixed Width: 258px
            height: 180, // Fixed Height: 180px
            padding: EdgeInsets
                .zero, // Remove fixed padding to allow edge positioning
            decoration: BoxDecoration(
              color: const Color(
                0xFF1E1E20,
              ).withValues(alpha: 0.0), // Transparent background
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1), // Subtle border
                width: 1,
              ),
            ),
            child: Stack(
              children: [
                // Main Content Column
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // --- TOP SECTION: Logo + Name + Date ---
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
                      child: Row(
                        children: [
                          // Logo Box (66x66)
                          Container(
                            width: 66,
                            height: 66,
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: Color(0xFF1E1E20), // Dark Grey for logo bg
                              shape: BoxShape.circle,
                            ),
                            child: widget.bill.iconPath != null
                                ? (widget.bill.iconPath!.toLowerCase().endsWith(
                                        '.svg',
                                      )
                                      ? SvgPicture.asset(
                                          widget.bill.iconPath!,
                                          fit: BoxFit.contain,
                                          colorFilter: const ColorFilter.mode(
                                            Colors.white,
                                            BlendMode.srcIn,
                                          ),
                                        )
                                      : Image.asset(
                                          widget.bill.iconPath!,
                                          fit: BoxFit.contain,
                                        ))
                                : Icon(
                                    widget.bill.icon!,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                          ),
                          const SizedBox(width: 16), // Gap: 16px
                          // Name & Date Wrapper
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  widget.bill.name, // e.g., "Netflix"
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Geist",
                                    fontSize: 22,
                                    fontWeight: FontWeight.w500, // Medium
                                    height: 1.0,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  formattedDate, // e.g., "12 July"
                                  style: const TextStyle(
                                    color: Color(0xFFFCF3EC), // Fade White
                                    fontFamily: "Geist",
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500, // Medium
                                    height: 1.6, // line-height 16px
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // --- BOTTOM SECTION: Amount ---
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '₹${widget.bill.amount.toInt()}', // e.g., ₹499
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: "Geist",
                              fontSize: 28, // Reduced to prevent slider overlay
                              fontWeight: FontWeight.w700, // Bold
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '/month',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.4),
                              fontFamily: "Geist",
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // --- TOP RIGHT: Three Dots Menu ---
                Positioned(
                  top: 16,
                  right: 16,
                  child: GestureDetector(
                    key: _billMenuKey,
                    onTap: () => _showBillMenu(context),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.25),
                          width: 1.0,
                        ),
                      ),
                      child: Icon(
                        Icons.more_horiz,
                        color: Colors.white.withValues(alpha: 0.5),
                        size: 12,
                      ),
                    ),
                  ),
                ),

                // --- RIGHT SIDE: Paid? Toggle Slider ---
                Positioned(
                  right: 16,
                  bottom: 24, // Align with the bottom / amount section
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 4.0,
                        ), // Nudge right
                        child: Text(
                          "Paid?",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.6),
                            fontFamily: "Geist",
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),

                      // The Slider Container (42x83)
                      Container(
                        width: 42,
                        height: 83,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFCF3EC).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Cross Button (Close/No)
                            GestureDetector(
                              onTap: () {
                                setState(() => _isPaid = false);
                                Navigator.pop(context); // Close modal
                              },
                              child: Container(
                                width: 34,
                                height: 34,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF7F80E4),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),

                            // Tick Button (Yes/Paid)
                            GestureDetector(
                              onTap: () {
                                setState(() => _isPaid = true);
                                Navigator.pop(context); // Close bill card
                                _showLinkPaymentModal(context);
                              },
                              child: Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: _isPaid == true
                                      ? const Color(0xFF4CAF50)
                                      : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check,
                                  color: _isPaid == true
                                      ? Colors.white
                                      : Colors.white.withValues(alpha: 0.3),
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAddTransactionModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
        decoration: const BoxDecoration(
          color: Color(0xFFF3F3F7),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 30),
                const Text(
                  "Add a Transaction",
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: "Geist",
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            // Amount Field
            Container(
              height: 53,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Amount:",
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Geist",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "₹${widget.bill.amount.toInt()}",
                    style: TextStyle(
                      color: Colors.black.withValues(alpha: 0.5),
                      fontFamily: "Geist",
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Merchant Field
            Container(
              height: 53,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Merchant:",
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Geist",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    widget.bill.name,
                    style: TextStyle(
                      color: Colors.black.withValues(alpha: 0.5),
                      fontFamily: "Geist",
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Payment Method Dropdown
            _PaymentMethodDropdown(),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context), // Cancel
                    child: Container(
                      height: 53,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.black.withValues(alpha: 0.1),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "Cancel",
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: "Geist",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context); // Close Add Transaction
                      Navigator.pop(context); // Close Link Payment (optional)
                      _showToast(
                        context,
                        message: "Transaction Added",
                        icon: Icons.check_circle_outline,
                      );
                    },
                    child: Container(
                      height: 53,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Center(
                        child: Text(
                          "Add Transaction",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Geist",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showLinkPaymentModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
        decoration: const BoxDecoration(
          color: Color(0xFFF3F3F7),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 30),
                const Text(
                  "Link Payment",
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: "Geist",
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text(
              "Is this the payment of your bill?",
              style: TextStyle(
                color: Colors.black,
                fontFamily: "Geist",
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(10),
                    child:
                        widget.bill.iconPath != null &&
                            widget.bill.iconPath!.toLowerCase().endsWith('.svg')
                        ? SvgPicture.asset(
                            widget.bill.iconPath!,
                            width: 24,
                            height: 24,
                            colorFilter: const ColorFilter.mode(
                              Color(0xFFDB202C), // Netflix Red approximation
                              BlendMode.srcIn,
                            ),
                          )
                        : Icon(
                            widget.bill.icon ?? Icons.receipt,
                            color: Colors.white,
                            size: 24,
                          ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.bill.name,
                          style: const TextStyle(
                            color: Colors.black,
                            fontFamily: "Geist",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "01 Sep 9:41am",
                          style: TextStyle(
                            color: Colors.black.withValues(alpha: 0.5),
                            fontFamily: "Geist",
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "- ₹${widget.bill.amount.toInt()}",
                    style: const TextStyle(
                      color: Color(0xFF8E8E93),
                      fontFamily: "Helvetica Neue",
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                _showToast(
                  context,
                  message: "Transaction Linked",
                  icon: Icons.link,
                );
              },
              child: Container(
                width: 222,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFF010101),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Center(
                  child: Text(
                    "Yes, Link this Transaction",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Geist",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                _showAddTransactionModal(context);
              },
              child: Container(
                height: 34,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.1),
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Add a transaction",
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Geist",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                _showToast(
                  context,
                  message: "Marked as Paid",
                  icon: Icons.check,
                );
              },
              child: Container(
                height: 34,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.1),
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Mark as Paid, Link Later",
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: "Geist",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ... [Include _BudgetCategoryItem, _BudgetSubItem, _BudgetGaugePainter, _RecentTransactionsList, _TransactionDetailModal, _IncomeSourceModal, _SpendingBreakdownModal, _SafeToSpendModal, _ModalTabSwitcher, etc. from previous response exactly as they were] ...
// (I am omitting the exact duplicates of the modal classes here to keep the answer concise, but in your final file, keep all the Modal classes defined in the previous step: _BudgetCategoryItem, _BudgetSubItem, etc.)

// --- REQUIRED SUB-WIDGETS FOR BUDGET & TRANSACTIONS ---
class _BudgetCategoryItem extends StatefulWidget {
  final String label, spent, total;
  final Color color;
  final double progress;
  final List<Widget> subItems;
  const _BudgetCategoryItem({
    required this.label,
    required this.spent,
    required this.total,
    required this.color,
    required this.progress,
    required this.subItems,
  });
  @override
  State<_BudgetCategoryItem> createState() => _BudgetCategoryItemState();
}

class _BudgetCategoryItemState extends State<_BudgetCategoryItem>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              if (widget.subItems.isNotEmpty)
                setState(() => _isExpanded = !_isExpanded);
            },
            behavior: HitTestBehavior.translucent,
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: widget.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  widget.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: widget.spent,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        text: " of ${widget.total}",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.white.withValues(alpha: 0.6),
                  size: 20,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: (widget.progress * 100).toInt(),
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: widget.color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                flex: ((1 - widget.progress) * 100).toInt(),
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2C2C2E),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: _isExpanded ? 1.0 : 0.0),
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            builder: (context, value, child) {
              return ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: value,
                  child: child,
                ),
              );
            },
            child: Column(
              children: [
                const SizedBox(height: 16),
                Divider(color: Colors.white.withValues(alpha: 0.1), height: 1),
                const SizedBox(height: 8),
                ...widget.subItems,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BudgetSubItem extends StatelessWidget {
  final String title, date, amount;
  const _BudgetSubItem({
    required this.title,
    required this.date,
    required this.amount,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.child_care,
                  color: Colors.black,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      date,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                amount,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Divider(
          color: Colors.white.withValues(alpha: 0.1),
          height: 1,
          thickness: 1,
        ),
      ],
    );
  }
}

class _RecentTransactionsList extends StatelessWidget {
  const _RecentTransactionsList();
  void _showTransactionDetail(BuildContext context, _TransactionData data) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.8),
      builder: (context) => _TransactionDetailModal(data: data),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = [
      _TransactionData(
        "Chips",
        "Wednesday 10:08am",
        "- ₹35",
        AppIcons.categoryPizza,
        "Food",
        "Cash",
      ),
      _TransactionData(
        "Onam Event",
        "Wednesday 8:23am",
        "- ₹99",
        AppIcons.categoryEntertainment,
        "Entertainment",
        "UPI",
      ),
      _TransactionData(
        "California Burrito",
        "Tuesday 5:53pm",
        "- ₹1,375",
        AppIcons.categoryShoppingBag,
        "Food",
        "Cash",
      ),
      _TransactionData(
        "McDonald's",
        "07 Sep 12:36pm",
        "- ₹630",
        AppIcons.categoryPizza, // Replaced: merchantMcdonalds deleted
        "Food",
        "UPI",
      ),
      _TransactionData(
        "Metro Hyderabad",
        "07 Sep 11:23am",
        "- ₹102",
        AppIcons.categoryBus, // Replaced: merchantMetroHyd deleted
        "Transport",
        "Card",
      ),
      _TransactionData(
        "Bike Maintenance",
        "03 Sep 6:33pm",
        "- ₹200",
        AppIcons.categoryWrench,
        "Transport",
        "Cash",
      ),
      _TransactionData(
        "Petrol",
        "03 Sep 6:26pm",
        "- ₹1,144",
        AppIcons.categoryFuel,
        "Transport",
        "Cash",
      ),

      _TransactionData(
        "Bheemas",
        "01 Sep 11:37am",
        "- ₹80",
        AppIcons.categoryPizza, // Replaced: merchantSwiggy deleted
        "Food",
        "Cash",
      ),
      _TransactionData(
        "PVR",
        "28 Aug 9:53pm",
        "- ₹400",
        AppIcons.categoryMovie, // Replaced: merchantPvr deleted
        "Entertainment",
        "Card",
      ),
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 50),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Recent Transactions",
            style: TextStyle(
              color: Color(0xFF010101),
              fontFamily: "Geist",
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: t.length,
            separatorBuilder: (_, __) => const SizedBox(height: 20),
            itemBuilder: (context, index) {
              return Dismissible(
                key: Key('transaction_${t[index].title}_$index'),
                direction: DismissDirection.startToEnd,
                confirmDismiss: (direction) async {
                  // Don't actually dismiss, just trigger edit
                  _showEditTransactionModal(context);
                  return false; // Prevent dismissal
                },
                background: Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF84B035),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.edit, color: Colors.white, size: 24),
                ),
                child: GestureDetector(
                  onTap: () => _showTransactionDetail(context, t[index]),
                  behavior: HitTestBehavior.opaque,
                  child: _TransactionItemRow(data: t[index]),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodDropdown extends StatefulWidget {
  @override
  _PaymentMethodDropdownState createState() => _PaymentMethodDropdownState();
}

class _PaymentMethodDropdownState extends State<_PaymentMethodDropdown> {
  bool _isExpanded = false;
  final List<String> _methods = [
    "UPI",
    "Debit Card",
    "Credit Card",
    "Cash",
    "Net Banking",
  ];
  String? _selectedMethod;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Container(
            height: 53,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedMethod ?? "Payment Method",
                  style: TextStyle(
                    color: _selectedMethod != null
                        ? Colors.black
                        : Colors.black.withValues(alpha: 0.5),
                    fontFamily: "Geist",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  _isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ),
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: _isExpanded ? 1.0 : 0.0),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
          builder: (context, value, child) {
            return ClipRect(
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: value,
                child: child,
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: _methods.map((method) {
                final isSelected = _selectedMethod == method;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMethod = method;
                      _isExpanded = false; // Close on select
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      border: method != _methods.last
                          ? Border(
                              bottom: BorderSide(
                                color: Colors.black.withValues(alpha: 0.1),
                                width: 1,
                              ),
                            )
                          : null,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: Colors.black, width: 1),
                            color: isSelected
                                ? Colors.black
                                : Colors.transparent,
                          ),
                          child: isSelected
                              ? const Icon(
                                  Icons.check,
                                  size: 14,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          method,
                          style: const TextStyle(
                            color: Colors.black,
                            fontFamily: "Geist",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

class _TransactionDetailModal extends StatelessWidget {
  final _TransactionData data;
  const _TransactionDetailModal({required this.data});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          color: Colors.black.withValues(alpha: 0.5),
          child: Center(
            child: GestureDetector(
              onTap: () {}, // Prevent close when tapping modal
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header section (outside scalloped container)
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Icon - 66x66 container with 42x42 icon
                          Container(
                            width: 66,
                            height: 66,
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: data.iconPath.toLowerCase().endsWith('.svg')
                                ? SvgPicture.asset(
                                    data.iconPath,
                                    width: 42,
                                    height: 42,
                                    fit: BoxFit.contain,
                                    colorFilter: const ColorFilter.mode(
                                      Colors.black,
                                      BlendMode.srcIn,
                                    ),
                                  )
                                : Image.asset(
                                    data.iconPath,
                                    width: 42,
                                    height: 42,
                                    fit: BoxFit.contain,
                                  ),
                          ),
                          const SizedBox(width: 20),
                          // Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "10 Sep, 10:08 AM",
                                      style: const TextStyle(
                                        color: Color(0xFF646470),
                                        fontFamily: "Geist",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        height: 1.0,
                                      ),
                                    ),
                                    // Edit button
                                    GestureDetector(
                                      onTap: () {
                                        _showEditTransactionModal(context);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(1),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              "Edit",
                                              style: TextStyle(
                                                color: Colors.white.withValues(
                                                  alpha: 0.7,
                                                ),
                                                fontFamily: "Geist",
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            Icon(
                                              Icons.edit_outlined,
                                              color: Colors.white.withValues(
                                                alpha: 0.7,
                                              ),
                                              size: 14,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Text(
                                      "Alankar",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: "Geist",
                                        fontSize: 26,
                                        fontWeight: FontWeight.w500,
                                        height: 1.0,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        "(Madineni Anitha)",
                                        style: TextStyle(
                                          color: Colors.white.withValues(
                                            alpha: 0.5,
                                          ),
                                          fontFamily: "Geist",
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                          height: 1.0,
                                          letterSpacing: 0.5,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Details card with background image
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Stack(
                        children: [
                          // Background Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              'assets/more_details_box.png',
                              width: double.infinity,
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                          // Content overlay
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildDetailRow(
                                  "Amount",
                                  data.amount.replaceAll("- ", "") + "0",
                                ),
                                const SizedBox(height: 16),
                                _buildDetailRow("What you bought", data.title),
                                const SizedBox(height: 16),
                                _buildDetailRow("Category", data.category),
                                const SizedBox(height: 16),
                                _buildDetailRow("Payment Method", data.method),
                                const SizedBox(height: 16),
                                _buildDetailRow(
                                  "UPI Transaction ID",
                                  "520899237896",
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Call button
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          // TODO: Handle dispute call
                        },
                        child: Container(
                          height: 57,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF6134),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(
                                Icons.phone_outlined,
                                color: Colors.white,
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Call for Dispute",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Geist",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1.0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.6),
            fontFamily: "Geist",
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(width: 16),
        Flexible(
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: "Geist",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

void _showEditTransactionModal(BuildContext context) {
  final TextEditingController itemController = TextEditingController(
    text: "Doughnut",
  );
  final TextEditingController categoryController = TextEditingController(
    text: "Food",
  );

  showDialog(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.5),
    builder: (context) => Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 27),
        child: Container(
          width: 337,
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E20),
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Edit Transaction",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Edit fields
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    // What you bought field
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "What you bought:",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontFamily: "Geist",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: itemController,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: "Geist",
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // Category field
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Category:",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontFamily: "Geist",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: categoryController,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: "Geist",
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Save button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GestureDetector(
                  onTap: () {
                    // TODO: Save the edited transaction
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: const Color(0xFF84B035),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Center(
                      child: Text(
                        "Save Changes",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "Geist",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _TransactionItemRow extends StatelessWidget {
  final _TransactionData data;
  const _TransactionItemRow({required this.data});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Center(
            child: data.iconPath.toLowerCase().endsWith('.svg')
                ? SvgPicture.asset(
                    data.iconPath,
                    width: 28,
                    height: 28,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  )
                : Image.asset(
                    data.iconPath,
                    width: 32,
                    height: 32,
                    fit: BoxFit.contain,
                  ),
          ),
        ),
      ),
      const SizedBox(width: 16),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              data.title,
              style: const TextStyle(
                color: Color(0xFF010101),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              data.date,
              style: const TextStyle(color: Color(0xFF8E8E93), fontSize: 12),
            ),
          ],
        ),
      ),
      Text(
        data.amount,
        textAlign: TextAlign.right,
        style: const TextStyle(
          color: AppColors.lightPurple,
          fontFamily: "Helvetica Neue",
          fontSize: 16,
          fontWeight: FontWeight.w500,
          height: 1.375, // line-height 22px / font-size 16px
          letterSpacing: 0.8, // 5% of 16px
        ),
      ),
    ],
  );
}

class _TransactionData {
  final String title, date, amount, category, method;
  final String iconPath;
  _TransactionData(
    this.title,
    this.date,
    this.amount,
    this.iconPath,
    this.category,
    this.method,
  );
}

// ==============================================================================
//  MISSING CLASSES (Restored)
// ==============================================================================

class SafeToSpendController extends ChangeNotifier {
  double totalBalance;
  double reservedSavings;
  double emergencyBuffer;
  double spendingLimitGoal;
  List<Bill> bills = [];
  bool isLoading = true;
  SafeToSpendController({
    required this.totalBalance,
    required this.reservedSavings,
    required this.emergencyBuffer,
    required this.spendingLimitGoal,
  });
}

class Bill {
  final String name;
  final DateTime dueDate;
  final double amount;
  final IconData? icon;
  final String? iconPath;

  Bill({
    required this.name,
    required this.dueDate,
    required this.amount,
    this.icon,
    this.iconPath,
  });
}

class _BudgetGaugePainter extends CustomPainter {
  final double percentage;
  final bool isOverspent;

  _BudgetGaugePainter({required this.percentage, this.isOverspent = false});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.6);
    final radius = size.width * 0.45;
    const strokeWidth = 14.0;

    // Clamp percentage to 100% for gauge fill (visual only)
    final clampedPercentage = percentage.clamp(0.0, 1.0);

    // Track Arc (background)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi * 1.2,
      pi * 1.4,
      false,
      Paint()
        ..color = AppColors.cloudWhite.withValues(alpha: 0.1)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );

    // Fill Arc (progress) - uses clamped percentage
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi * 1.2,
      pi * 1.4 * clampedPercentage,
      false,
      Paint()
        ..color = isOverspent ? AppColors.red : AppColors.green
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );
  }

  @override
  bool shouldRepaint(covariant _BudgetGaugePainter oldDelegate) =>
      oldDelegate.percentage != percentage ||
      oldDelegate.isOverspent != isOverspent;
}

class _IncomeSourceModal extends StatelessWidget {
  const _IncomeSourceModal();
  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: Colors.transparent,
    insetPadding: const EdgeInsets.symmetric(horizontal: 20),
    child: Container(
      width: 337,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Income Source",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Total Card
          Container(
            width: double.infinity,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E20),
              borderRadius: BorderRadius.circular(15),
              // Could add pattern image here if available, e.g.
              // image: DecorationImage(image: AssetImage('assets/bar-texture.png'), fit: BoxFit.cover, opacity: 0.2),
            ),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  "₹24,000",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Helvetica Neue",
                    fontSize: 26, // Updated font size
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Earned this Month",
                  style: TextStyle(
                    color: Color(0xFF8E8E93),
                    fontFamily: "Geist",
                    fontSize: 10, // Updated font size
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Column(
              children: const [
                _IncomeListItem(
                  icon: Icons.business,
                  label: "Salary",
                  percent: "83%",
                  amount: "₹20k",
                  isSelected:
                      true, // To show the blue border/highlight style if needed
                ),
                const SizedBox(height: 16),
                _IncomeListItem(
                  icon: Icons.code_rounded,
                  label: "Coding Freelance",
                  percent: "17%",
                  amount: "₹4k",
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _IncomeListItem extends StatelessWidget {
  final IconData icon;
  final String label, percent, amount;
  final bool isSelected;
  const _IncomeListItem({
    required this.icon,
    required this.label,
    required this.percent,
    required this.amount,
    this.isSelected = false,
  });
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFFD1D1D6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: const Color(0xFF3C3C43), size: 24),
      ),
      const SizedBox(width: 14),
      Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: "Geist",
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      const Spacer(),
      Text(
        percent,
        style: const TextStyle(
          color: Color(0xFF636366),
          fontFamily: "Geist",
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      const SizedBox(width: 8),
      Text(
        amount,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: "Geist",
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}

class _SpendingBreakdownModal extends StatefulWidget {
  const _SpendingBreakdownModal();
  @override
  State<_SpendingBreakdownModal> createState() =>
      _SpendingBreakdownModalState();
}

class _SpendingBreakdownModalState extends State<_SpendingBreakdownModal> {
  int _selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: 337,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E20),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Spending Breakdown",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              "₹19,500",
              style: TextStyle(
                color: Colors.white,
                fontFamily: "Geist",
                fontSize: 32,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              "Spent this Month",
              style: TextStyle(
                color: Color(0xFF8E8E93),
                fontFamily: "Geist",
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 24),
            _ModalTabSwitcher(
              selectedIndex: _selectedTab,
              onTabChanged: (index) => setState(() => _selectedTab = index),
            ),
            const SizedBox(height: 24),
            _selectedTab == 0
                ? const Column(
                    children: [
                      _SpendingCategoryItem(
                        icon: Icons.local_pizza_outlined,
                        iconColor: Colors.white,
                        bgColor: Color(0xFF6B7AED),
                        label: "Food",
                        percent: "51%",
                        amount: "₹10k",
                      ),
                      SizedBox(height: 14),
                      _SpendingCategoryItem(
                        icon: Icons.movie_outlined,
                        iconColor: Colors.white,
                        bgColor: Color(0xFFFF6134),
                        label: "Movie",
                        percent: "13%",
                        amount: "₹2,500",
                      ),
                    ],
                  )
                : const Column(
                    children: [
                      _SpendingTransactionItem(
                        icon: Icons.local_pizza_outlined,
                        name: "Concu",
                        dateOrMethod: "06 Jul 9:41am",
                        amount: "- ₹4,500",
                      ),
                      SizedBox(height: 14),
                      _SpendingTransactionItem(
                        icon: Icons.local_gas_station,
                        name: "Ratnadeep",
                        dateOrMethod: "01 Jul • Cash",
                        amount: "- ₹7,000",
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}

class _SafeToSpendModal extends StatefulWidget {
  const _SafeToSpendModal();
  @override
  State<_SafeToSpendModal> createState() => _SafeToSpendModalState();
}

class _SafeToSpendModalState extends State<_SafeToSpendModal> {
  int _selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: 337,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E20),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Safe to Spend",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: 0.62,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "₹12,456",
              style: TextStyle(
                color: Colors.white,
                fontFamily: "Geist",
                fontSize: 32,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              "Spent this Month",
              style: TextStyle(
                color: Color(0xFF8E8E93),
                fontFamily: "Geist",
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 24),
            _ModalTabSwitcher(
              selectedIndex: _selectedTab,
              onTabChanged: (index) => setState(() => _selectedTab = index),
            ),
            const SizedBox(height: 24),
            _selectedTab == 0
                ? const Column(
                    children: [
                      _SpendingCategoryItem(
                        icon: Icons.local_pizza_outlined,
                        iconColor: Colors.white,
                        bgColor: Color(0xFF6B7AED),
                        label: "Food",
                        percent: "80%",
                        amount: "₹10k",
                      ),
                      SizedBox(height: 14),
                      _SpendingCategoryItem(
                        icon: Icons.movie_outlined,
                        iconColor: Colors.white,
                        bgColor: Color(0xFFFF6134),
                        label: "Movie",
                        percent: "20%",
                        amount: "₹2,456",
                      ),
                    ],
                  )
                : const Column(
                    children: [
                      _SpendingTransactionItem(
                        icon: Icons.shopping_bag_outlined,
                        name: "Tommy Hilfiger",
                        dateOrMethod: "02 Jul • Card",
                        amount: "- ₹6,456",
                      ),
                      SizedBox(height: 14),
                      _SpendingTransactionItem(
                        icon: Icons.local_pizza_outlined,
                        name: "Concu",
                        dateOrMethod: "06 Jul 9:41am",
                        amount: "- ₹4,000",
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}

class _ModalTabSwitcher extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabChanged;
  const _ModalTabSwitcher({
    required this.selectedIndex,
    required this.onTabChanged,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          _buildTabItem(0, "Categories"),
          _buildTabItem(1, "Transactions"),
        ],
      ),
    );
  }

  Widget _buildTabItem(int index, String label) {
    bool isSelected = selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTabChanged(index),
        child: Container(
          padding: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected
                    ? const Color(0xFFFF6134)
                    : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.5),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _SpendingCategoryItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor, bgColor;
  final String label, percent, amount;
  const _SpendingCategoryItem({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.label,
    required this.percent,
    required this.amount,
  });
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
        child: Icon(icon, color: iconColor, size: 18),
      ),
      const SizedBox(width: 12),
      Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      const Spacer(),
      Text(
        percent,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.3),
          fontSize: 14,
        ),
      ),
      const SizedBox(width: 12),
      Text(
        amount,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}

class _SpendingTransactionItem extends StatelessWidget {
  final IconData icon;
  final String name, dateOrMethod, amount;
  const _SpendingTransactionItem({
    required this.icon,
    required this.name,
    required this.dateOrMethod,
    required this.amount,
  });
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.black, size: 20),
      ),
      const SizedBox(width: 16),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              dateOrMethod,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
      Text(
        amount,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.5),
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}

// ---------------------------------------------------------------------------
// BUDGET MENU ITEM COMPONENT
// Used in the budget dropdown menu (Edit/Add options)
// ---------------------------------------------------------------------------

/// Budget Menu Item
/// A menu item with icon button and label for budget menu
/// Styling:
/// - height: 32px
/// - gap: 8px
class _BudgetMenuItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback onTap;
  final double iconSize;

  const _BudgetMenuItem({
    required this.iconPath,
    required this.label,
    required this.onTap,
    this.iconSize = 12, // Default 12px, Add icon uses 16px
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 32,
        child: Row(
          children: [
            // ACTION MENU BUTTON (icon container)
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.onyx.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(
                  100,
                ), // Large radius for circle
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: iconSize,
                  height: iconSize,
                  colorFilter: const ColorFilter.mode(
                    AppColors.fadeWhite,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 8),

            // LABEL TEXT
            Text(
              label,
              style: AppTypography.label2.copyWith(
                color: AppColors.cloudWhite,
                fontFeatures: const [
                  FontFeature.disable('liga'),
                  FontFeature.disable('clig'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
