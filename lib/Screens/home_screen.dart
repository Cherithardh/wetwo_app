import 'dart:math';
import 'dart:ui'; // Required for BackdropFilter
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// ---------------------------------------------------------------------------
// IMPORTS (Replace with your actual file paths)
// ---------------------------------------------------------------------------
import '../services/finance_service.dart';
import '../Profile/profile_screen.dart';
import 'settings/settings_screen.dart';

// ---------------------------------------------------------------------------
// MAIN HOME SCREEN
// ---------------------------------------------------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final SafeToSpendController controller;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const _TopNavBar(),

              const SizedBox(height: 20),

              // 2. DASHBOARD MAIN
              DashboardMainSection(totalBalance: controller.totalBalance),

              const SizedBox(height: 4),

              // 3. SECTION 2 - STS & BILLS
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

                      // --- UPDATED: DARKER DIVIDER ---
                      Container(
                        width: 1,
                        height: 80,
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        color: Colors.white.withOpacity(
                          0.3,
                        ), // Changed from 0.1 to 0.3
                      ),

                      Expanded(
                        child: _UpcomingBillsSection(bills: controller.bills),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 4. BUDGET CARD
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: _BudgetCard(),
              ),

              const SizedBox(height: 12),

              // 5. RECENT TRANSACTIONS LIST
              const _RecentTransactionsList(),
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================================================================
//  SECTION 1: DASHBOARD MAIN
// ==============================================================================

class DashboardMainSection extends StatelessWidget {
  final double totalBalance;

  const DashboardMainSection({super.key, required this.totalBalance});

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
          const Text(
            "Monthly Pocket",
            style: TextStyle(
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

          // Income/Expense Stack
          const _IncomeExpenseStack(),
        ],
      ),
    );
  }
}

class _IncomeExpenseStack extends StatelessWidget {
  const _IncomeExpenseStack();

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
          // LAYER 1: INCOME CARD (Clickable)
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
                  image: const DecorationImage(
                    image: AssetImage('assets/income_bg.png'),
                    fit: BoxFit.cover,
                    opacity: 0.3,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Income",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        "₹24,000",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "Geist",
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // LAYER 2: SPENDING CARD (Clickable)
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
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Spending",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        "₹19,500",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "Geist",
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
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

// ---------------------------------------------------------------------------
// SECTION 2: SAFE TO SPEND & BILLS
// ---------------------------------------------------------------------------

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
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Safe to Spend",
              style: TextStyle(
                color: Color(0xFF8E8E93),
                fontFamily: "Geist",
                fontSize: 12,
                fontWeight: FontWeight.w500,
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
                const Positioned(
                  bottom: 0,
                  child: Icon(
                    Icons.arrow_drop_up,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          FittedBox(
            child: Row(
              children: [
                Text(
                  "₹12,456",
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  "/20k",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontFamily: "Geist",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 4),
                const Text(
                  "62%",
                  style: TextStyle(
                    color: Color(0xFF8E8E93),
                    fontFamily: "Geist",
                    fontSize: 10,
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

  void _showBillOverlay(BuildContext context, Bill bill) {
    final dateStr = "${bill.dueDate.day} ${_getMonthName(bill.dueDate.month)}";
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
                onTap: () {},
                child: _HomeBillCard(bill: bill, dateStr: dateStr),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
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
    ];
    return months[month - 1];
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
                onTap: () => _showBillOverlay(context, bill),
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
                          color: Colors.black,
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
                              "${bill.dueDate.day} ${_getMonthName(bill.dueDate.month)}",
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

class _HomeBillCard extends StatefulWidget {
  final Bill bill;
  final String dateStr;
  const _HomeBillCard({required this.bill, required this.dateStr});
  @override
  State<_HomeBillCard> createState() => _HomeBillCardState();
}

class _HomeBillCardState extends State<_HomeBillCard> {
  bool? _isPaid;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1E).withOpacity(0.85),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: const BoxDecoration(
                              color: Color(0xFF2A2A2E),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              widget.bill.icon,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.bill.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: "Geist",
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.dateStr,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.5),
                                  fontSize: 14,
                                  fontFamily: "Geist",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '₹${widget.bill.amount.toInt()}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 42,
                              fontWeight: FontWeight.w600,
                              fontFamily: "Geist",
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '/month',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.4),
                              fontSize: 22,
                              fontWeight: FontWeight.w400,
                              fontFamily: "Geist",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 42,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFCF3EC).withOpacity(0.25),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          'Paid?',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            fontFamily: "Geist",
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () {
                          setState(() => _isPaid = false);
                          Navigator.pop(context);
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
                      const SizedBox(height: 9),
                      GestureDetector(
                        onTap: () {
                          setState(() => _isPaid = true);
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: _isPaid == true
                                ? const Color(0xFF4CAF50)
                                : const Color(0xFF2A2A2E),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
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
      ),
    );
  }
}

// ==============================================================================
//  SECTION 3: BUDGET CARD (UPDATED: Added Shopping Breakdown)
// ==============================================================================

class _BudgetCard extends StatefulWidget {
  const _BudgetCard();

  @override
  State<_BudgetCard> createState() => _BudgetCardState();
}

class _BudgetCardState extends State<_BudgetCard> {
  String _selectedMonth = "April";
  final List<String> _months = ["January", "February", "March", "April"];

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
          // Header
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
                const Text(
                  "Your Budget",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(Icons.more_vert, color: Colors.white.withOpacity(0.7)),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Month Dropdown
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedMonth,
                    icon: const Padding(
                      padding: EdgeInsets.only(left: 4.0),
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    dropdownColor: const Color(0xFF1E1E20),
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: "Helvetica Neue",
                      fontSize: 12,
                    ),
                    onChanged: (String? newValue) =>
                        setState(() => _selectedMonth = newValue!),
                    items: _months
                        .map<DropdownMenuItem<String>>(
                          (String value) => DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
          ),

          // Gauge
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

          // Budget Items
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

                // --- UPDATED: Shopping now has SubItems ---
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

class _BudgetCategoryItemState extends State<_BudgetCategoryItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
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
          if (_isExpanded) ...[
            const SizedBox(height: 16),
            Divider(color: Colors.white.withOpacity(0.1), height: 1),
            const SizedBox(height: 8),
            ...widget.subItems,
          ],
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
    // Icon changes based on category approximation
    IconData icon = Icons.shopping_bag; // Default shopping
    if (title.contains("School") ||
        title.contains("Nanny") ||
        title.contains("Books"))
      icon = Icons.child_care;
    if (title.contains("Groceries")) icon = Icons.local_grocery_store;

    return Padding(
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
            child: Icon(icon, color: Colors.black, size: 20),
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
    );
  }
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

// ==============================================================================
//  SECTION 4: RECENT TRANSACTIONS (Clickable)
// ==============================================================================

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
    final List<_TransactionData> transactions = [
      _TransactionData(
        "Chips",
        "Wednesday 10:08am",
        "- ₹35",
        Icons.local_pizza_outlined,
        "Food",
        "Cash",
      ),
      _TransactionData(
        "Onam Event",
        "Wednesday 8:23am",
        "- ₹99",
        Icons.confirmation_number_outlined,
        "Entertainment",
        "UPI",
      ),
      _TransactionData(
        "California Burrito",
        "Tuesday 5:53pm",
        "- ₹1,375",
        Icons.lunch_dining,
        "Food",
        "Cash",
      ),
      _TransactionData(
        "McDonald's",
        "07 Sep 12:36pm",
        "- ₹630",
        Icons.fastfood,
        "Food",
        "Card",
      ),
      _TransactionData(
        "Metro Hyderabad",
        "07 Sep 11:23am",
        "- ₹102",
        Icons.directions_subway,
        "Transport",
        "Metro Card",
      ),
      _TransactionData(
        "Bike Maintenance",
        "03 Sep 6:33pm",
        "- ₹200",
        Icons.build_outlined,
        "Repairs",
        "Cash",
      ),
      _TransactionData(
        "Petrol",
        "03 Sep 6:26pm",
        "- ₹1,144",
        Icons.local_gas_station,
        "Fuel",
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
            itemCount: transactions.length,
            separatorBuilder: (_, __) => const SizedBox(height: 20),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () =>
                    _showTransactionDetail(context, transactions[index]),
                behavior: HitTestBehavior.opaque,
                child: _TransactionItemRow(data: transactions[index]),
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
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(data.icon, color: const Color(0xFFE53935), size: 40),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                data.date,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              const Text(
                "Edit",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
              const Icon(Icons.edit, color: Colors.white, size: 12),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            data.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E20),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _buildDetailRow(
                  "Amount",
                  data.amount.replaceAll("- ", ""),
                  isBold: true,
                ),
                const SizedBox(height: 24),
                _buildDetailRow("What you bought", data.category),
                const SizedBox(height: 24),
                _buildDetailRow("Category", data.category),
                const SizedBox(height: 24),
                _buildDetailRow("Payment Method", data.method),
              ],
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const CircleAvatar(
              backgroundColor: Color(0xFF333333),
              child: Icon(Icons.close, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: isBold ? 20 : 16,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _TransactionData {
  final String title, date, amount;
  final IconData icon;
  final String category, method;
  _TransactionData(
    this.title,
    this.date,
    this.amount,
    this.icon,
    this.category,
    this.method,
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
        child: Icon(data.icon, color: Colors.white, size: 20),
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
        style: const TextStyle(
          color: Color(0xFF010101),
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}

// ==============================================================================
//  MODALS (Income, Spending, SafeToSpend)
// ==============================================================================

class _IncomeSourceModal extends StatelessWidget {
  const _IncomeSourceModal();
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
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image: AssetImage('assets/income_bg.png'),
                  fit: BoxFit.cover,
                  opacity: 0.3,
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "₹24,000",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Geist",
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Earned this Month",
                    style: TextStyle(
                      color: Color(0xFF8E8E93),
                      fontFamily: "Geist",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const _IncomeListItem(
              icon: Icons.work_outline,
              label: "Salary",
              percent: "83%",
              amount: "₹20k",
            ),
            const SizedBox(height: 16),
            const _IncomeListItem(
              icon: Icons.code,
              label: "Coding Freelance",
              percent: "17%",
              amount: "₹4k",
            ),
          ],
        ),
      ),
    );
  }
}

class _IncomeListItem extends StatelessWidget {
  final IconData icon;
  final String label, percent, amount;
  const _IncomeListItem({
    required this.icon,
    required this.label,
    required this.percent,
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
        child: Icon(icon, color: Colors.black, size: 22),
      ),
      const SizedBox(width: 16),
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
          color: Color(0xFF8E8E93),
          fontFamily: "Geist",
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      const SizedBox(width: 12),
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
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _selectedTab == 0
                  ? Column(
                      key: const ValueKey(0),
                      children: const [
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
                        SizedBox(height: 14),
                        _SpendingCategoryItem(
                          icon: Icons.grass,
                          iconColor: Colors.white,
                          bgColor: Color(0xFF8CC63F),
                          label: "Groceries",
                          percent: "36%",
                          amount: "₹7,000",
                        ),
                      ],
                    )
                  : Column(
                      key: const ValueKey(1),
                      children: const [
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
                        SizedBox(height: 14),
                        _SpendingTransactionItem(
                          icon: Icons.shopping_bag_outlined,
                          name: "PVR",
                          dateOrMethod: "02 Jul • Card",
                          amount: "- ₹2,500",
                        ),
                      ],
                    ),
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
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _selectedTab == 0
                  ? Column(
                      key: const ValueKey(0),
                      children: const [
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
                  : Column(
                      key: const ValueKey(1),
                      children: const [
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
                        SizedBox(height: 14),
                        _SpendingTransactionItem(
                          icon: Icons.local_gas_station,
                          name: "Petrol",
                          dateOrMethod: "01 Jul • Cash",
                          amount: "- ₹2,000",
                        ),
                      ],
                    ),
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
            color: Colors.transparent,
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
  final Color iconColor;
  final Color bgColor;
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
          color: Colors.white.withOpacity(0.3),
          fontSize: 14,
          fontWeight: FontWeight.w500,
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
                color: Colors.white.withOpacity(0.5),
                fontSize: 12,
                fontWeight: FontWeight.w400,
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

// ==============================================================================
//  HELPER: TOP NAV & OTHERS (Standard)
// ==============================================================================
class _TopNavBar extends StatelessWidget {
  const _TopNavBar();
  @override
  Widget build(BuildContext context) => Container(
    height: 56,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SettingsScreen()),
          ),
          child: const CircleAvatar(
            backgroundColor: Color(0xFF30303B),
            child: Icon(Icons.settings, color: Colors.white),
          ),
        ),
        const Text(
          "Hello, Arjun!",
          style: TextStyle(
            color: Colors.white,
            fontFamily: "Helvetica Neue",
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          ),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFF30303B),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              'assets/user-button.svg',
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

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
