import 'dart:math';
import 'dart:ui'; // Required for BackdropFilter
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwo_app/constants/app_icons.dart';

// ---------------------------------------------------------------------------
// IMPORTS (Replace with your actual file paths)
// ---------------------------------------------------------------------------
import '../Design System/colors.dart';
import '../services/finance_service.dart';
import '../Profile/profile_screen.dart';
import 'settings/settings_screen.dart';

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
      backgroundColor: Colors.black,
      body: GestureDetector(
        onHorizontalDragEnd: (details) {
          // Swipe left (negative velocity) to switch to shared mode
          // Swipe right (positive velocity) to switch to personal mode
          if (details.primaryVelocity != null) {
            if (details.primaryVelocity! < -300 && !_isShared) {
              _toggleMode(); // Swipe left → shared
            } else if (details.primaryVelocity! > 300 && _isShared) {
              _toggleMode(); // Swipe right → personal
            }
          }
        },
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                _TopNavBar(isShared: _isShared, onToggle: _toggleMode),

                const SizedBox(height: 20),

                // Dashboard Main
                DashboardMainSection(
                  totalBalance: controller.totalBalance,
                  isShared: _isShared,
                ),

                const SizedBox(height: 4),

                // Safe to Spend & Bills
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: SizedBox(
                    height: 118,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 145,
                          child: _SafeToSpendComponent(
                            amount: 12456,
                            limit: 20000,
                            percentage: 0.62,
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 80,
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          color: Colors.white.withOpacity(0.3),
                        ),
                        Expanded(
                          child: _UpcomingBillsSection(bills: controller.bills),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Budget Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _BudgetCard(isShared: _isShared),
                ),

                const SizedBox(height: 12),

                // Transactions
                const _RecentTransactionsList(),
              ],
            ),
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
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          // Left: Settings
          _NavIconButton(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            ),
            child: const Icon(
              Icons.settings_outlined,
              color: Colors.white,
              size: 24,
            ),
          ),

          const SizedBox(width: 12),

          // Left: Animated Title (adjacent to settings)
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
              style: const TextStyle(
                color: Colors.white,
                fontFamily: "Geist",
                fontSize: 26,
                fontWeight: FontWeight.w500,
                height: 1.0,
              ),
            ),
          ),

          // Spacer pushes profile button to the right
          const Spacer(),

          // Right: Profile button (tap to go to profile, swipe to toggle mode)
          GestureDetector(
            onHorizontalDragEnd: (details) {
              // Swipe left or right to toggle between personal and shared mode
              if ((details.primaryVelocity! < 0 && !isShared) ||
                  (details.primaryVelocity! > 0 && isShared)) {
                onToggle();
              }
            },
            onTap: () {
              // Tap navigates to the profile screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              width: 44,
              height: 44,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isShared
                    ? const Color(0xFF4A4A55)
                    : const Color(0xFF30303B),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: isShared
                      ? Colors.white.withOpacity(0.4)
                      : Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: isShared
                    ? const Icon(
                        Icons.group_outlined,
                        key: ValueKey('shared'),
                        color: Colors.white,
                        size: 24,
                      )
                    : SvgPicture.asset(
                        AppIcons.user,
                        key: const ValueKey('personal'),
                        width: 24,
                        height: 24,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
              ),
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

  String _formatMoney(double v) {
    final n = v.round();
    final s = n.toString();
    final RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    final mathFunc = (Match match) => '${match[1]},';
    return s.replaceAllMapped(reg, mathFunc);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isShared ? "Our Pocket" : "Monthly Pocket",
            style: const TextStyle(
              color: Colors.white,
              fontFamily: "Geist",
              fontSize: 32,
              fontWeight: FontWeight.w700,
              height: 1.0,
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Total Balance",
            style: TextStyle(
              color: Color(0xFF8E8E93),
              fontFamily: "Helvetica Neue",
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "₹${_formatMoney(totalBalance)}",
            style: const TextStyle(
              color: Colors.white,
              fontFamily: "Geist",
              fontSize: 40,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              height: 1.0,
            ),
          ),

          const SizedBox(height: 16),

          _IncomeExpenseStack(isShared: isShared),
        ],
      ),
    );
  }
}

class _IncomeExpenseStack extends StatelessWidget {
  final bool isShared;
  const _IncomeExpenseStack({this.isShared = false});

  // (Dialog methods kept same as before)
  void _showIncomeDetails(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: const _IncomeSourceModal(),
      ),
    );
  }

  void _showSpendingDetails(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: const _SpendingBreakdownModal(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: () => _showIncomeDetails(context),
              child: Container(
                height: 87,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF333333),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isShared ? "Combined Income" : "Income", // Dynamic Label
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "₹24,000",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "Helvetica Neue",
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          height: 1.22, // line-height 22px / font-size 18px
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 70,
            left: 0,
            child: GestureDetector(
              onTap: () => _showSpendingDetails(context),
              child: Container(
                width: 280,
                height: 87,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6134),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isShared
                          ? "Household Spending"
                          : "Spending", // Dynamic Label
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        "₹19,500",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "Helvetica Neue",
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          height: 1.22, // line-height 22px / font-size 18px
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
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
  String _selectedMonth = "April";
  final List<String> _months = ["January", "February", "March", "April"];
  bool _isMonthExpanded = false;
  OverlayEntry? _monthOverlay;
  final GlobalKey _monthButtonKey = GlobalKey();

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
                    left: BorderSide(color: Colors.white.withOpacity(0.3)),
                    right: BorderSide(color: Colors.white.withOpacity(0.3)),
                    bottom: BorderSide(color: Colors.white.withOpacity(0.3)),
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
                                  color: Colors.white.withOpacity(0.15),
                                ),
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              month,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontFamily: "Helvetica Neue",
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
    final RenderBox button = context.findRenderObject() as RenderBox;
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
            top: position.dy + 10,
            right: 32,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1E).withOpacity(0.75),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.15),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Edit Budget option
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            _showManageBudgetsSheet(context);
                          },
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.edit_outlined,
                                  color: Colors.white.withOpacity(0.7),
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  "Edit Budget",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Geist",
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Add Budget option
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            _showAddBudgetSheet(context);
                          },
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add,
                                  color: Colors.white.withOpacity(0.7),
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  "Add Budget",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Geist",
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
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
        ],
      ),
    );
  }

  void _showAddBudgetSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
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
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: Colors.black,
                      size: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Budget Category field
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Budget Category:",
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Shopping",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontFamily: "Geist",
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Limit field
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Limit:",
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "₹4,000",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontFamily: "Geist",
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Frequency field
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(16),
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "Monthly",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "Geist",
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey[300]!),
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
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Center(
                          child: Text(
                            "Create Budget",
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
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _showManageBudgetsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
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
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: Colors.black,
                      size: 28,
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
              const SizedBox(height: 12),
              // Budget item 2 - Shopping
              _buildBudgetEditItem(
                context: context,
                color: Colors.orange,
                category: "Shopping",
                amount: "₹20,000",
              ),
              const SizedBox(height: 24),
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey[300]!),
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
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Center(
                          child: Text(
                            "Save Budget",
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
              const SizedBox(height: 16),
            ],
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
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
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
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    category,
                    style: const TextStyle(
                      color: Colors.black,
                      fontFamily: "Geist",
                      fontSize: 18,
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
                  fontSize: 18,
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
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Monthly",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.chevron_right, color: Colors.grey[400]),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Delete button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Delete Budget",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: "Geist",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.delete_outline, color: Colors.orange[400], size: 22),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.white.withOpacity(0.3),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.isShared
                      ? "Household Budget"
                      : "Your Budget", // Dynamic Label
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                GestureDetector(
                  onTap: () => _showBudgetMenu(context),
                  child: Icon(
                    Icons.more_vert,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                key: _monthButtonKey,
                onTap: _toggleMonthDropdown,
                child: Container(
                  width: 83,
                  height: 32,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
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
                      Text(
                        _selectedMonth,
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: "Helvetica Neue",
                          fontSize: 12,
                        ),
                      ),
                      AnimatedRotation(
                        turns: _isMonthExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 300),
                        child: const Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 180,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(216, 169),
                  painter: _BudgetGaugePainter(),
                ),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      "56%",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "₹5,600",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 26,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "₹10,000 budget",
                      style: TextStyle(
                        color: Colors.grey,
                        fontFamily: "Geist",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                _BudgetCategoryItem(
                  label: "Childcare",
                  spent: "₹8k",
                  total: "₹60k",
                  color: Colors.blue,
                  progress: 0.2,
                  subItems: const [
                    _BudgetSubItem(
                      title: "School Fees",
                      date: "05 Apr 9:00am",
                      amount: "- ₹4,500",
                    ),
                    _BudgetSubItem(
                      title: "Nanny Service",
                      date: "02 Apr 6:00pm",
                      amount: "- ₹2,500",
                    ),
                    _BudgetSubItem(
                      title: "Books & Toys",
                      date: "01 Apr 11:30am",
                      amount: "- ₹1,000",
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const _BudgetCategoryItem(
                  label: "Shopping",
                  spent: "₹4k",
                  total: "₹20k",
                  color: Color(0xFFFF6134),
                  progress: 0.35,
                  subItems: [
                    _BudgetSubItem(
                      title: "Groceries",
                      date: "15 Apr 5:30pm",
                      amount: "- ₹2,500",
                    ),
                    _BudgetSubItem(
                      title: "Clothing",
                      date: "10 Apr 11:00am",
                      amount: "- ₹1,200",
                    ),
                    _BudgetSubItem(
                      title: "Amazon",
                      date: "08 Apr 2:15pm",
                      amount: "- ₹300",
                    ),
                  ],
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

class _NavIconButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  const _NavIconButton({required this.onTap, required this.child});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF30303B),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _SafeToSpendComponent extends StatelessWidget {
  final double amount, limit, percentage;
  const _SafeToSpendComponent({
    required this.amount,
    required this.limit,
    required this.percentage,
  });
  void _showSafeToSpendDetails(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: const _SafeToSpendModal(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showSafeToSpendDetails(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                "Safe to Spend",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF8E8E93),
                  fontFamily: "Geist",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1.0, // line-height 100%
                  letterSpacing: 0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 60,
            width: 100,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                CustomPaint(
                  size: const Size(100, 60),
                  painter: _ArcGaugePainter(percentage: percentage),
                ),
                Positioned(
                  bottom: 0,
                  child: Transform.rotate(
                    // Rotate arrow: -90° at 0%, 0° at 50%, +90° at 100%
                    // For 62%, angle = (0.62 - 0.5) * 180° = 21.6°
                    angle: (percentage - 0.5) * 3.14159,
                    child: const Icon(
                      Icons.arrow_drop_up,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          SizedBox(
            width: 130,
            height: 18,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "₹12,456/20k",
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 1.0, // line-height 100%
                    letterSpacing: 0,
                  ),
                ),
                Text(
                  "62%",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF8E8E93),
                    fontFamily: "Geist",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 1.0, // line-height 100%
                    letterSpacing: 0,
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

class _ArcGaugePainter extends CustomPainter {
  final double percentage;
  _ArcGaugePainter({required this.percentage});
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;
    const strokeWidth = 8.0;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi,
      pi,
      false,
      Paint()
        ..color = Colors.white.withOpacity(0.2)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi,
      pi * percentage,
      false,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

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
            color: Colors.black.withOpacity(0.3),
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
              icon: Icons.design_services,
            ),
            Bill(
              name: "Spotify",
              dueDate: DateTime.now().add(const Duration(days: 5)),
              amount: 119,
              icon: Icons.music_note,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Upcoming Bills",
          style: TextStyle(
            color: const Color(0xFFFCF3EC).withOpacity(0.7),
            fontFamily: "Geist",
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 56,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: displayBills.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final bill = displayBills[index];
              return GestureDetector(
                onTap: () => _showBillDetail(context, bill),
                child: Container(
                  width: 121,
                  height: 56,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E20),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xFF151419),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(bill.icon, color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              bill.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: "Geist",
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "${bill.dueDate.day} ${_monthName(bill.dueDate.month)}",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.5),
                                fontFamily: "Geist",
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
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
            padding: const EdgeInsets.symmetric(
              vertical: 24,
            ), // Vertical Padding: 24px
            decoration: BoxDecoration(
              color: const Color(
                0xFF1E1E20,
              ).withOpacity(0.0), // Transparent background
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: Colors.white.withOpacity(0.1), // Subtle border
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
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                            child: Icon(
                              widget.bill.icon,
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
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
                              color: Colors.white.withOpacity(0.4),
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

                // --- RIGHT SIDE: Paid? Toggle Slider ---
                Positioned(
                  right: 16,
                  top: 0, // Align with top content roughly
                  bottom: 0, // Stretch vertically to center
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Paid?",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontFamily: "Geist",
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),

                        // The Slider Container (42x83)
                        Container(
                          width: 42,
                          height: 83,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFFCF3EC,
                            ).withOpacity(0.1), // Faint background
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
                                    color: Color(
                                      0xFF7F80E4,
                                    ), // Purple/Blue accent from screenshot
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
                                  // Add logic to mark bill as paid here
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  width:
                                      34, // Slightly smaller visual touch target in stack
                                  height: 34,
                                  decoration: BoxDecoration(
                                    // If paid, show green, else show dark grey placeholder
                                    color: _isPaid == true
                                        ? const Color(0xFF4CAF50)
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: Colors.white.withOpacity(
                                      0.3,
                                    ), // Faded tick initially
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
                ),
              ],
            ),
          ),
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
        border: Border.all(color: Colors.white.withOpacity(0.3)),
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
                          color: Colors.white.withOpacity(0.6),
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
                  color: Colors.white.withOpacity(0.6),
                  size: 20,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: widget.progress,
              backgroundColor: const Color(0xFF2C2C2E),
              valueColor: AlwaysStoppedAnimation<Color>(widget.color),
              minHeight: 4,
            ),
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
                Divider(color: Colors.white.withOpacity(0.1), height: 1),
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
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                amount,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Divider(color: Colors.white.withOpacity(0.1), height: 1, thickness: 1),
      ],
    );
  }
}

class _RecentTransactionsList extends StatelessWidget {
  const _RecentTransactionsList();
  void _showTransactionDetail(BuildContext context, _TransactionData data) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.8),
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
        AppIcons.merchantCaliforniaBurrito,
        "Food",
        "Cash",
      ),
      _TransactionData(
        "McDonald's",
        "07 Sep 12:36pm",
        "- ₹630",
        AppIcons.merchantMcdonalds,
        "Food",
        "UPI",
      ),
      _TransactionData(
        "Metro Hyderabad",
        "07 Sep 11:23am",
        "- ₹102",
        AppIcons.merchantMetroHyd,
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
        AppIcons.merchantSwiggy,
        "Food",
        "Cash",
      ),
      _TransactionData(
        "PVR",
        "28 Aug 9:53pm",
        "- ₹400",
        AppIcons.merchantPvr,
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
              return GestureDetector(
                onTap: () => _showTransactionDetail(context, t[index]),
                behavior: HitTestBehavior.opaque,
                child: _TransactionItemRow(data: t[index]),
              );
            },
          ),
        ],
      ),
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
          color: Colors.black.withOpacity(0.5),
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
                                      onTap: () {},
                                      child: Padding(
                                        padding: const EdgeInsets.all(1),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              "Edit",
                                              style: TextStyle(
                                                color: Colors.white.withOpacity(
                                                  0.7,
                                                ),
                                                fontFamily: "Geist",
                                                fontSize: 14,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            Icon(
                                              Icons.edit_outlined,
                                              color: Colors.white.withOpacity(
                                                0.7,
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
                                          color: Colors.white.withOpacity(0.5),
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
                    // Details card with scalloped bottom edge
                    ClipPath(
                      clipper: _ScallopedClipper(),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2A2A2E),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.all(16),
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
                            const SizedBox(height: 16),
                          ],
                        ),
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
            color: Colors.white.withOpacity(0.6),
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

// Custom clipper for scalloped bottom edge
class _ScallopedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    const scallops = 15; // Number of scallops
    final scallopWidth = size.width / scallops;
    final scallopRadius = scallopWidth / 2;

    // Start from top-left
    path.moveTo(0, 0);

    // Top edge
    path.lineTo(size.width, 0);

    // Right edge
    path.lineTo(size.width, size.height - scallopRadius);

    // Bottom edge with scallops (right to left)
    for (int i = scallops - 1; i >= 0; i--) {
      final x = i * scallopWidth;
      path.arcToPoint(
        Offset(x, size.height - scallopRadius),
        radius: Radius.circular(scallopRadius),
        clockwise: false,
      );
    }

    // Left edge
    path.lineTo(0, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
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
  final FinanceService _s = FinanceService();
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
  final IconData icon;
  Bill({
    required this.name,
    required this.dueDate,
    required this.amount,
    required this.icon,
  });
}

class _BudgetGaugePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.6);
    final radius = size.width * 0.45;
    const strokeWidth = 14.0;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi * 1.2,
      pi * 1.4,
      false,
      Paint()
        ..color = Colors.white.withOpacity(0.1)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi * 1.2,
      pi * 1.4 * 0.56,
      false,
      Paint()
        ..color = const Color(0xFF84B035)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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
                      color: Colors.white.withOpacity(0.1),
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
                  icon: Icons.work_outline,
                  label: "Salary",
                  percent: "83%",
                  amount: "₹20k",
                  isSelected:
                      true, // To show the blue border/highlight style if needed
                ),
                const SizedBox(height: 16),
                _IncomeListItem(
                  icon: Icons.code,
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
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.black, size: 22),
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
                      color: Colors.white.withOpacity(0.1),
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
                      color: Colors.white.withOpacity(0.1),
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
                backgroundColor: Colors.white.withOpacity(0.2),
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
          bottom: BorderSide(color: Colors.white.withOpacity(0.2), width: 1),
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
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.5),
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
        style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 14),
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
                color: Colors.white.withOpacity(0.5),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
      Text(
        amount,
        style: TextStyle(
          color: Colors.white.withOpacity(0.5),
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
