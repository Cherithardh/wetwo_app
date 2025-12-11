import 'package:flutter/material.dart';
import 'dart:math';
import '../services/finance_service.dart';
import 'settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final SafeToSpendController controller;
  late final ScrollController _billsScrollController;

  @override
  void initState() {
    super.initState();
    // Initialize controller. Note: We don't pass dummy data anymore
    // because it fetches from Supabase automatically.
    controller = SafeToSpendController(
      totalBalance: 0, // Will be updated by loadData()
      reservedSavings: 8000,
      emergencyBuffer: 2000,
      spendingLimitGoal: 20000,
    );
    _billsScrollController = ScrollController();
  }

  @override
  void dispose() {
    _billsScrollController.dispose();
    controller.dispose();
    super.dispose();
  }

  String _formatRupee(double v) {
    final n = v.round();
    final s = n.toString();
    final sb = StringBuffer();
    var count = 0;
    for (var i = s.length - 1; i >= 0; i--) {
      sb.write(s[i]);
      count++;
      if (i > 0 && count % 3 == 0) sb.write(',');
    }
    return sb.toString().split('').reversed.join('');
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Fixed Heights from Figma
    const double incomeCardHeight = 87.0;
    final double spendingCardHeight = max(110.0, screenWidth * 0.16);

    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: AnimatedBuilder(
          // Wrap the whole body in AnimatedBuilder to react to loading state
          animation: controller,
          builder: (context, _) {
            // Loading State Handling
            if (controller.isLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFFFF6B47)),
              );
            }

            return LayoutBuilder(
              builder: (context, constraints) {
                final bottomPad = MediaQuery.of(context).padding.bottom;
                final scrollBottom = max(bottomPad + 56, 56.0);

                return SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: scrollBottom),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- TOP HEADER ---
                      const TopHeaderBar(username: "Arjun"),

                      // --- BODY CONTENT ---
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header to Title Gap (32px)
                            const SizedBox(height: 32),

                            // Title
                            const Text(
                              'Monthly Pocket',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Geist",
                                fontSize: 32,
                                fontWeight: FontWeight.w700,
                                height: 22 / 32,
                                letterSpacing: 0,
                              ),
                            ),

                            // Title to Label Gap (20px)
                            const SizedBox(height: 20),

                            // Label
                            const Text(
                              'Total Balance',
                              style: TextStyle(
                                color: Color(0xFF9B9B9B),
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontFamily: "Geist",
                              ),
                            ),

                            // Label to Amount Gap (5px)
                            const SizedBox(height: 5),

                            // Big Amount (Fetched from Supabase)
                            Text(
                              '₹${_formatRupee(controller.totalBalance)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: "Geist",
                                fontSize: 40,
                                fontWeight: FontWeight.w700,
                                height: 22 / 40,
                                letterSpacing: 1.04,
                              ),
                            ),

                            // Amount to Cards Gap (11px)
                            const SizedBox(height: 11),

                            // --- INCOME & EXPENSE LAYOUT ---
                            SizedBox(
                              height: 156,
                              width: double.infinity,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    top: 0,
                                    child: IncomeCard(
                                      height: incomeCardHeight,
                                      // TODO: Fetch this from Supabase too if needed
                                      amountText: '₹24,000',
                                      imageAsset: 'assets/income_bg.png',
                                      onTap: () {},
                                    ),
                                  ),
                                  Positioned(
                                    left: 8,
                                    right: 40,
                                    top: incomeCardHeight - 20,
                                    child: SpendingCard(
                                      height: spendingCardHeight,
                                      amountText: '₹19,500',
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Cards to Safe/Bills Gap (28px)
                            const SizedBox(height: 28),

                            // --- SAFE TO SPEND & BILLS ROW ---
                            Container(
                              height: 118,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 145,
                                    height: 118,
                                    child: SafeToSpendGauge(
                                      value: controller.safeToSpendAmount,
                                      goal: controller.spendingLimitGoal,
                                      percent: controller.percentOfGoal,
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Upcoming Bills',
                                          style: TextStyle(
                                            color: Color(0xFFBFBFBF),
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        SizedBox(
                                          width: double.infinity,
                                          height: 56, // Carousel Height
                                          child: ListView.separated(
                                            controller: _billsScrollController,
                                            scrollDirection: Axis.horizontal,
                                            physics:
                                                const BouncingScrollPhysics(),
                                            shrinkWrap: true,
                                            primary: false,
                                            itemCount: controller.bills.length,
                                            separatorBuilder: (_, __) =>
                                                const SizedBox(width: 8),
                                            itemBuilder: (context, i) {
                                              final b = controller.bills[i];
                                              return UpcomingBillPill(bill: b);
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Gap: Bills to Budget (28px)
                            const SizedBox(height: 28),

                            const BudgetSection(),

                            // Gap: Budget to Transactions (20px)
                            const SizedBox(height: 20),

                            const RecentTransactionsSection(),

                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Add a new bill (Async to Supabase)
          final newBill = Bill(
            name: "New Bill",
            dueDate: DateTime.now().add(const Duration(days: 3)),
            amount: 199,
            icon: Icons.receipt_long,
          );

          await controller.addNewBill(newBill);

          // Scroll to end
          if (_billsScrollController.hasClients) {
            _billsScrollController.animateTo(
              _billsScrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        },
        backgroundColor: const Color(0xFFFF6B47),
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// CONTROLLER: SUPABASE INTEGRATED
// ---------------------------------------------------------------------------

class SafeToSpendController extends ChangeNotifier {
  // Ensure 'FinanceService' is imported correctly at the top
  final FinanceService _service = FinanceService();

  double totalBalance = 0;
  double reservedSavings = 8000;
  double emergencyBuffer = 2000;
  double spendingLimitGoal = 20000;

  List<Bill> bills = [];
  bool isLoading = true;

  SafeToSpendController({
    required this.totalBalance,
    required this.reservedSavings,
    required this.emergencyBuffer,
    required this.spendingLimitGoal,
    List<Bill>? initialBills,
  }) {
    loadData();
  }

  // NEW: Fetch all data from Supabase
  Future<void> loadData() async {
    isLoading = true;
    notifyListeners();

    try {
      // 1. Fetch Income
      totalBalance = await _service.getMonthlyIncome();

      // 2. Fetch Bills
      final billsData = await _service.getBills();

      // Convert DB map to your Bill object
      bills = billsData.map((data) {
        return Bill(
          name: data['name'],
          amount: (data['amount'] as num).toDouble(),
          dueDate: _getNextDueDate(data['due_day']),
          icon: _getIconFromDbString(data['icon']),
        );
      }).toList();
    } catch (e) {
      debugPrint("Error loading data: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // NEW: Add Bill to Supabase
  Future<void> addNewBill(Bill bill) async {
    await _service.addBill(
      bill.name,
      bill.amount,
      bill.dueDate.day,
      "receipt", // Default icon string for now
    );
    await loadData();
  }

  // Helper: Map string from DB to IconData
  IconData _getIconFromDbString(String? iconName) {
    switch (iconName) {
      case 'netflix':
        return Icons.movie;
      case 'water':
        return Icons.water_drop;
      case 'electric':
        return Icons.flash_on;
      case 'phone':
        return Icons.phone_android;
      case 'internet':
        return Icons.wifi;
      default:
        return Icons.receipt_long;
    }
  }

  // Helper: Calculate next due date from a day number
  DateTime _getNextDueDate(int day) {
    final now = DateTime.now();
    if (now.day > day) {
      return DateTime(now.year, now.month + 1, day);
    }
    return DateTime(now.year, now.month, day);
  }

  double get upcomingBillsSum {
    final now = DateTime.now();
    final window = now.add(const Duration(days: 30));
    return bills
        .where((b) => !b.dueDate.isBefore(now) && b.dueDate.isBefore(window))
        .fold(0.0, (p, e) => p + e.amount);
  }

  double get safeToSpendAmount {
    final val =
        totalBalance - (reservedSavings + upcomingBillsSum + emergencyBuffer);
    return val < 0 ? 0 : val;
  }

  double get percentOfGoal {
    if (spendingLimitGoal == 0) return 0.0;
    final p = safeToSpendAmount / spendingLimitGoal;
    return p.clamp(0.0, 1.0);
  }
}

// ---------------------------------------------------------------------------
// MODELS & UI HELPERS (Unchanged from Previous Pixel Perfect Code)
// ---------------------------------------------------------------------------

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

String _monthName(int m) {
  const names = [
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
  if (m < 1 || m > 12) return '';
  return names[m - 1];
}

class SafeToSpendGauge extends StatelessWidget {
  final double value;
  final double goal;
  final double percent;

  const SafeToSpendGauge({
    super.key,
    required this.value,
    required this.goal,
    required this.percent,
  });

  String _formatCompact(double v) {
    if (v >= 1000) return '${(v / 1000).toStringAsFixed(0)}k';
    return v.toStringAsFixed(0);
  }

  String _formatMoney(double v) {
    final n = v.round();
    final s = n.toString();
    final sb = StringBuffer();
    var count = 0;
    for (var i = s.length - 1; i >= 0; i--) {
      sb.write(s[i]);
      count++;
      if (i > 0 && count % 3 == 0) sb.write(',');
    }
    return sb.toString().split('').reversed.join('');
  }

  @override
  Widget build(BuildContext context) {
    const double gaugeSize = 126.0;

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        const Positioned(
          top: 0,
          child: Text(
            'Safe to Spend',
            style: TextStyle(
              color: Color(0xFF9B9B9B),
              fontSize: 14,
              fontFamily: 'Geist',
              fontWeight: FontWeight.w500,
              height: 22 / 14,
              letterSpacing: 0,
            ),
          ),
        ),
        Positioned(
          top: 30,
          child: SizedBox(
            width: gaugeSize,
            height: gaugeSize,
            child: CustomPaint(
              size: const Size(gaugeSize, gaugeSize),
              painter: _SafeGaugePainter(percent: percent, stroke: 10.0),
            ),
          ),
        ),
        Positioned(
          top: 96,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '₹${_formatMoney(value)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Geist',
                ),
              ),
              Text(
                '/${_formatCompact(goal)}',
                style: const TextStyle(
                  color: Color(0xFF555555),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Geist',
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '${(percent * 100).round()}%',
                style: const TextStyle(
                  color: Color(0xFF555555),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Geist',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SafeGaugePainter extends CustomPainter {
  final double percent;
  final double stroke;

  _SafeGaugePainter({required this.percent, required this.stroke});

  @override
  void paint(Canvas canvas, Size size) {
    const startAngle = pi * 0.90;
    const sweepAngle = pi * 1.20;

    final center = Offset(size.width / 2, size.height * 0.5);
    final radius = (size.width / 2) - stroke;

    final bgPaint = Paint()
      ..color = const Color(0xFF2C2C2E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      bgPaint,
    );

    final progressPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    final currentSweep = sweepAngle * percent.clamp(0.0, 1.0);
    if (currentSweep > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        currentSweep,
        false,
        progressPaint,
      );
    }

    final pointerAngle = startAngle + currentSweep;
    final pointerRadius = radius - stroke + 1.0;
    final px = center.dx + pointerRadius * cos(pointerAngle);
    final py = center.dy + pointerRadius * sin(pointerAngle);

    final pointerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final path = Path();
    const pointerSize = 5.5;

    canvas.save();
    canvas.translate(px, py);
    canvas.rotate(pointerAngle + (pi / 2));
    path.moveTo(0, -pointerSize);
    path.lineTo(-pointerSize + 1, pointerSize);
    path.lineTo(pointerSize - 1, pointerSize);
    path.close();
    canvas.drawPath(path, pointerPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SafeGaugePainter oldDelegate) =>
      oldDelegate.percent != percent || oldDelegate.stroke != stroke;
}

class UpcomingBillPill extends StatelessWidget {
  final Bill bill;
  const UpcomingBillPill({super.key, required this.bill});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        debugPrint("Navigate to Upcoming Bill: ${bill.name}");
      },
      child: Container(
        width: 121,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E20),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 8,
              top: 7,
              child: Container(
                width: 41,
                height: 41,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20.5),
                ),
                child: Center(
                  child: Icon(
                    bill.icon,
                    size: 20,
                    color: const Color(0xFFFCF3EC),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 53,
              top: 0,
              bottom: 0,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    bill.name,
                    style: const TextStyle(
                      color: Color(0xFFFCF3EC),
                      fontFamily: "Geist",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      height: 1.0,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${bill.dueDate.day} ${_monthName(bill.dueDate.month)}',
                    style: TextStyle(
                      color: const Color(0xFFFCF3EC).withOpacity(0.5),
                      fontFamily: "Geist",
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      height: 2.2,
                    ),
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

class TopHeaderBar extends StatelessWidget {
  final String username;
  const TopHeaderBar({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CircleIconButton(icon: Icons.menu, onTap: () {}),
          Text(
            "Hello, $username!",
            style: const TextStyle(
              color: Colors.white,
              fontFamily: "Geist",
              fontSize: 26,
              fontWeight: FontWeight.w500,
              height: 28 / 26,
              letterSpacing: 26 * 0.02,
            ),
          ),
          _CircleIconButton(
            icon: Icons.person_outline,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleIconButton({required this.icon, required this.onTap});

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
          border: Border.all(color: const Color(0x33FFFFFF), width: 1),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}

class IncomeCard extends StatelessWidget {
  final double height;
  final String amountText;
  final String imageAsset;
  final VoidCallback onTap;

  const IncomeCard({
    super.key,
    required this.height,
    required this.amountText,
    required this.imageAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xFF3B3B3B),
          boxShadow: const [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
          image: DecorationImage(
            image: AssetImage(imageAsset),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.35),
              BlendMode.darken,
            ),
            onError: (e, s) {},
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Income',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Geist",
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 22 / 16,
                      letterSpacing: 16 * 0.02,
                    ),
                  ),
                ],
              ),
              Text(
                amountText,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: "Geist",
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SpendingCard extends StatelessWidget {
  final double height;
  final String amountText;
  const SpendingCard({
    super.key,
    required this.height,
    required this.amountText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFF6B47),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 12,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Spending',
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Geist",
              fontSize: 16,
              fontWeight: FontWeight.w500,
              height: 22 / 16,
              letterSpacing: 16 * 0.02,
            ),
          ),
          Text(
            amountText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class BudgetSection extends StatelessWidget {
  const BudgetSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Your Budget',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  fontFamily: "Geist",
                ),
              ),
              Icon(Icons.more_vert, color: Colors.white.withValues(alpha: 0.6)),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 160,
            child: Stack(
              children: [
                const Align(
                  alignment: Alignment.bottomCenter,
                  child: BudgetGauge(spent: 5600, budget: 10000),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2E),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "April",
                          style: TextStyle(
                            color: Color(0xFF9B9B9B),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: Color(0xFF9B9B9B),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          const BudgetCategoryTile(
            name: "Childcare",
            spent: 8000,
            total: 60000,
            color: Color(0xFF64B5F6),
          ),
          const SizedBox(height: 16),
          const BudgetCategoryTile(
            name: "Shopping",
            spent: 4000,
            total: 20000,
            color: Color(0xFFFF8A65),
          ),
        ],
      ),
    );
  }
}

class BudgetGauge extends StatelessWidget {
  final double spent;
  final double budget;
  const BudgetGauge({super.key, required this.spent, required this.budget});

  String _formatMoney(double v) {
    final n = v.round();
    final s = n.toString();
    final sb = StringBuffer();
    var count = 0;
    for (var i = s.length - 1; i >= 0; i--) {
      sb.write(s[i]);
      count++;
      if (i > 0 && count % 3 == 0) sb.write(',');
    }
    return sb.toString().split('').reversed.join('');
  }

  @override
  Widget build(BuildContext context) {
    final percent = (spent / budget).clamp(0.0, 1.0);
    const double size = 180.0;
    return SizedBox(
      width: size,
      height: size * 0.80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(size, size),
            painter: _BudgetGaugePainter(percent: percent),
          ),
          Positioned(
            top: 55,
            child: Column(
              children: [
                Text(
                  '${(percent * 100).round()}%',
                  style: const TextStyle(
                    color: Color(0xFF9B9B9B),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '₹${_formatMoney(spent)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Geist",
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '₹${_formatMoney(budget)} budget',
                  style: const TextStyle(
                    color: Color(0xFF555555),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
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

class _BudgetGaugePainter extends CustomPainter {
  final double percent;
  _BudgetGaugePainter({required this.percent});

  @override
  void paint(Canvas canvas, Size size) {
    const startAngle = pi * 0.8;
    const sweepAngle = pi * 1.4;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 12.0;

    final bgPaint = Paint()
      ..color = const Color(0xFF2C2C2E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      bgPaint,
    );

    final activePaint = Paint()
      ..color = const Color(0xFF8CC63F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final currentSweep = sweepAngle * percent;
    if (currentSweep > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        currentSweep,
        false,
        activePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BudgetGaugePainter oldDelegate) =>
      oldDelegate.percent != percent;
}

class BudgetCategoryTile extends StatelessWidget {
  final String name;
  final double spent;
  final double total;
  final Color color;

  const BudgetCategoryTile({
    super.key,
    required this.name,
    required this.spent,
    required this.total,
    required this.color,
  });

  String _formatK(double v) => '₹${(v / 1000).toStringAsFixed(0)}k';

  @override
  Widget build(BuildContext context) {
    final percent = (spent / total).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 10),
              Text(
                name,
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
                      text: _formatK(spent),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: ' of ${_formatK(total)}',
                      style: const TextStyle(
                        color: Color(0xFF757575),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.keyboard_arrow_down, color: Color(0xFF757575)),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 6,
            child: Row(
              children: [
                Expanded(
                  flex: (percent * 100).toInt(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                Expanded(
                  flex: 100 - (percent * 100).toInt(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2E),
                      borderRadius: BorderRadius.circular(3),
                    ),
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

class RecentTransactionsSection extends StatelessWidget {
  const RecentTransactionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionItem(
        name: "Chips",
        date: "Wednesday 10:08am",
        amount: "- ₹35",
        icon: Icons.fastfood,
        iconColor: Colors.black,
      ),
      TransactionItem(
        name: "Onam Event",
        date: "Wednesday 8:23am",
        amount: "- ₹99",
        icon: Icons.confirmation_number,
        iconColor: Colors.black,
      ),
      TransactionItem(
        name: "California Burrito",
        date: "Tuesday 5:53pm",
        amount: "- ₹1,375",
        icon: Icons.restaurant,
        iconColor: Colors.redAccent,
      ),
      TransactionItem(
        name: "McDonald’s",
        date: "07 Sep 12:36pm",
        amount: "- ₹630",
        icon: Icons.lunch_dining,
        iconColor: const Color(0xFFFFC72C),
      ),
      TransactionItem(
        name: "Metro Hyderabad",
        date: "07 Sep 11:23am",
        amount: "- ₹102",
        icon: Icons.train,
        iconColor: Colors.blue[800]!,
      ),
      TransactionItem(
        name: "Bike Maintenance",
        date: "03 Sep 6:33pm",
        amount: "- ₹200",
        icon: Icons.build,
        iconColor: Colors.black,
      ),
      TransactionItem(
        name: "Petrol",
        date: "03 Sep 6:26pm",
        amount: "- ₹1,144",
        icon: Icons.local_gas_station,
        iconColor: Colors.black,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Transactions',
            style: TextStyle(
              color: Color(0xFF1C1C1E),
              fontSize: 20,
              fontWeight: FontWeight.w600,
              fontFamily: "Geist",
            ),
          ),
          const SizedBox(height: 20),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: transactions.length,
            separatorBuilder: (context, index) => const SizedBox(height: 20),
            itemBuilder: (context, index) {
              return TransactionTile(item: transactions[index]);
            },
          ),
        ],
      ),
    );
  }
}

class TransactionItem {
  final String name;
  final String date;
  final String amount;
  final IconData icon;
  final Color iconColor;
  TransactionItem({
    required this.name,
    required this.date,
    required this.amount,
    required this.icon,
    required this.iconColor,
  });
}

class TransactionTile extends StatelessWidget {
  final TransactionItem item;
  const TransactionTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F7),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(item.icon, color: item.iconColor, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                style: const TextStyle(
                  color: Color(0xFF1C1C1E),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: "Geist",
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.date,
                style: const TextStyle(
                  color: Color(0xFF8E8E93),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Text(
          item.amount,
          style: const TextStyle(
            color: Color(0xFF1C1C1E),
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: "Geist",
          ),
        ),
      ],
    );
  }
}
