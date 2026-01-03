import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'dart:ui';
import 'package:wetwo_app/blocs/bills/bills_bloc.dart';
import 'package:wetwo_app/blocs/bills/bills_event.dart';
import 'package:wetwo_app/blocs/bills/bills_state.dart';
import 'package:wetwo_app/repositories/bills_repository.dart';
import 'package:wetwo_app/Components/charts/calendar_grid.dart';
import 'package:wetwo_app/Components/cards/total_bill_card.dart';
import 'package:wetwo_app/models/calendar_day_model.dart';
import 'package:wetwo_app/models/bill_info_model.dart';
import 'package:wetwo_app/constants/mock_bill_data.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 2);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showBillsOverlay(BuildContext context, CalendarDayModel day) {
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => _BillsOverlayDialog(day: day),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BillsBloc(billsRepository: context.read<BillsRepository>())
            ..add(BillsScreenInitial(month: DateTime.now())),

      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: _buildTabBar(),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildDayView(),
                _buildWeekView(),
                _buildMonthView(),
                _buildYearView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: _tabController,
      tabs: const [
        Tab(text: "Day"),
        Tab(text: "Week"),
        Tab(text: "Month"),
        Tab(text: "Year"),
      ],
      labelColor: Colors.white,
      unselectedLabelColor: Color(0x4DFFFFFF),
      labelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 14,
      ),
      indicatorColor: Color(0xD9FF6134),
      indicatorSize: TabBarIndicatorSize.tab,
      indicatorWeight: 2.0,
    );
  }

  Widget _buildDayView() {
    return BlocBuilder<BillsBloc, BillsState>(
      builder: (context, state) {
        if (state is BillsLoading || state is BillsInitial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is BillsLoadFailure) {
          return Center(
            child: Text(
              "Error: ${state.error}",
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        if (state is BillsLoadSuccess) {
          // Find today's bills
          final today = DateTime.now().day;
          final todayData = state.calendarDays.firstWhere(
            (day) => day.dayNumber == today,
            orElse: () => CalendarDayModel(dayNumber: today),
          );

          if (todayData.bills.isEmpty) {
            return _buildEmptyDayState();
          }

          // Show bills for today
          final dateStr = DateFormat('d MMMM').format(DateTime.now());
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                ...todayData.bills.map(
                  (bill) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _BillCard(bill: bill, dateStr: dateStr),
                  ),
                ),
              ],
            ),
          );
        }
        return _buildEmptyDayState();
      },
    );
  }

  Widget _buildWeekView() {
    return BlocBuilder<BillsBloc, BillsState>(
      builder: (context, state) {
        if (state is BillsLoading || state is BillsInitial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is BillsLoadFailure) {
          return Center(
            child: Text(
              "Error: ${state.error}",
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        if (state is BillsLoadSuccess) {
          // Calculate current week range (Monday to Sunday)
          final now = DateTime.now();
          final weekday = now.weekday; // 1=Monday, 7=Sunday
          final startOfWeek = now.day - weekday + 1;
          final endOfWeek = startOfWeek + 6;

          // Collect all bills for the week
          final List<Map<String, dynamic>> weekBills = [];
          for (final day in state.calendarDays) {
            if (day.dayNumber >= startOfWeek && day.dayNumber <= endOfWeek) {
              for (final bill in day.bills) {
                final dateStr = DateFormat(
                  'd MMMM',
                ).format(DateTime(now.year, now.month, day.dayNumber));
                weekBills.add({'bill': bill, 'dateStr': dateStr});
              }
            }
          }

          if (weekBills.isEmpty) {
            return _buildEmptyWeekState();
          }

          // Show bills for the week
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                ...weekBills.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _BillCard(
                      bill: item['bill'],
                      dateStr: item['dateStr'],
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return _buildEmptyWeekState();
      },
    );
  }

  Widget _buildEmptyWeekState() {
    return Center(
      child: SizedBox(
        width: 313,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Illustration
            Image.asset(
              'assets/no_bills_today.png',
              width: 180,
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 28),
            // "No bills this week" text
            const Text(
              'No bills this week',
              style: TextStyle(
                color: Color(0xFF84B035),
                fontSize: 26,
                fontWeight: FontWeight.w500,
                fontFamily: "Geist",
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            // Subtitle
            Text(
              'Looks like you\'re all caught up. Enjoy the peace of mind!',
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 12,
                fontWeight: FontWeight.w500,
                fontFamily: "Geist",
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyDayState() {
    return Center(
      child: SizedBox(
        width: 313,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Illustration
            Image.asset(
              'assets/no_bills_today.png',
              width: 180,
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 28),
            // "No bills today" text
            const Text(
              'No bills today',
              style: TextStyle(
                color: Color(0xFF84B035),
                fontSize: 26,
                fontWeight: FontWeight.w500,
                fontFamily: "Geist",
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            // Subtitle
            Text(
              'Looks like you\'re all caught up. Enjoy the peace of mind!',
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 12,
                fontWeight: FontWeight.w500,
                fontFamily: "Geist",
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthView() {
    return BlocBuilder<BillsBloc, BillsState>(
      builder: (context, state) {
        if (state is BillsLoading || state is BillsInitial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is BillsLoadFailure) {
          return Center(
            child: Text(
              "Error: ${state.error}",
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        if (state is BillsLoadSuccess) {
          return Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: CalendarGrid(
                        days: state.calendarDays,
                        offset: state.offset,
                        onDayTap: (day) => _showBillsOverlay(context, day),
                      ),
                    ),
                  ),
                ),
              ),
              TotalBillCard(
                totalAmount: state.totalMonthAmount,
                days: state.calendarDays.length,
                offset: state.offset,
              ),
            ],
          );
        }
        return const Center(
          child: Text(
            "Something went wrong",
            style: TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }

  Widget _buildYearView() {
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final currentYear = DateTime.now().year;

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: months.length,
      itemBuilder: (context, index) {
        return _MonthExpansionTile(
          monthName: months[index],
          monthIndex: index + 1,
          year: currentYear,
        );
      },
    );
  }
}

// ============================================================================
// MONTH EXPANSION TILE FOR YEAR VIEW
// ============================================================================

class _MonthExpansionTile extends StatefulWidget {
  final String monthName;
  final int monthIndex;
  final int year;

  const _MonthExpansionTile({
    required this.monthName,
    required this.monthIndex,
    required this.year,
  });

  @override
  State<_MonthExpansionTile> createState() => _MonthExpansionTileState();
}

class _MonthExpansionTileState extends State<_MonthExpansionTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    // Use mock data for all months
    final monthDays = getMockCalendarDataForMonth(widget.monthIndex);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF2A2A2E), width: 1),
        ),
        child: Column(
          children: [
            // Month header row
            InkWell(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.monthName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Geist",
                      ),
                    ),
                    AnimatedRotation(
                      turns: _isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white.withOpacity(0.5),
                        size: 28,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Expanded calendar
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: _buildMonthCalendar(monthDays),
              crossFadeState: _isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 200),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthCalendar(List<CalendarDayModel> monthDays) {
    // Get number of days in month
    final daysInMonth = DateTime(widget.year, widget.monthIndex + 1, 0).day;
    // Get the weekday of the first day (1=Monday, 7=Sunday)
    final firstDayWeekday = DateTime(widget.year, widget.monthIndex, 1).weekday;
    // Offset for Monday-start week (0-indexed)
    final offset = firstDayWeekday - 1;

    const dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final totalCells = ((offset + daysInMonth) / 7).ceil() * 7;

    // Create a map of day number to bills
    final Map<int, List<BillInfoModel>> billsByDay = {};
    for (final day in monthDays) {
      if (day.bills.isNotEmpty) {
        billsByDay[day.dayNumber] = day.bills;
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Column(
        children: [
          // Day headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: dayNames
                .map(
                  (day) => Expanded(
                    child: Center(
                      child: Text(
                        day,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.4),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          // Calendar grid
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: totalCells,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 6,
              crossAxisSpacing: 4,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              if (index < offset || index >= offset + daysInMonth) {
                return const SizedBox.shrink();
              }
              final dayNumber = index - offset + 1;
              final isToday =
                  widget.year == DateTime.now().year &&
                  widget.monthIndex == DateTime.now().month &&
                  dayNumber == DateTime.now().day;
              final hasBills = billsByDay.containsKey(dayNumber);
              final bills = billsByDay[dayNumber] ?? [];

              return GestureDetector(
                onTap: hasBills
                    ? () => _showBillsForDay(context, dayNumber, bills)
                    : null,
                child: Container(
                  decoration: BoxDecoration(
                    color: isToday
                        ? const Color(0xFF7F80E4)
                        : hasBills && bills.length > 1
                        ? Colors.transparent
                        : const Color(0xFF151419),
                    image: hasBills && bills.length > 1
                        ? const DecorationImage(
                            image: AssetImage('assets/multi-bill.png'),
                            fit: BoxFit.cover,
                            repeat: ImageRepeat.repeat,
                            opacity: 0.4,
                          )
                        : null,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: hasBills && bills.length > 1
                      ? _buildMultiBillCell(dayNumber, bills, isToday)
                      : hasBills && bills.length == 1
                      ? _buildSingleBillCell(bills.first)
                      : _buildEmptyDayCell(dayNumber, isToday),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyDayCell(int dayNumber, bool isToday) {
    return Center(
      child: Text(
        dayNumber.toString(),
        style: TextStyle(
          color: isToday ? Colors.white : const Color(0xFF646470),
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSingleBillCell(BillInfoModel bill) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          bill.iconAsset,
          height: 18,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ],
    );
  }

  Widget _buildMultiBillCell(
    int dayNumber,
    List<BillInfoModel> bills,
    bool isToday,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 4),
        Text(
          dayNumber.toString(),
          style: TextStyle(
            color: isToday ? Colors.white : const Color(0xFF646470),
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 1),
        if (bills.length == 2)
          Image.asset(
            "assets/two-bills.png",
            width: 16,
            errorBuilder: (_, __, ___) => const SizedBox(),
          )
        else if (bills.length == 3)
          Image.asset(
            "assets/three-bills.png",
            width: 16,
            errorBuilder: (_, __, ___) => const SizedBox(),
          )
        else
          Image.asset(
            "assets/multi-bills.png",
            width: 16,
            errorBuilder: (_, __, ___) => const SizedBox(),
          ),
      ],
    );
  }

  void _showBillsForDay(
    BuildContext context,
    int dayNumber,
    List<BillInfoModel> bills,
  ) {
    final dateStr = DateFormat(
      'd MMMM',
    ).format(DateTime(widget.year, widget.monthIndex, dayNumber));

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
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ...bills.map(
                        (bill) => Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 6,
                          ),
                          child: _BillCard(bill: bill, dateStr: dateStr),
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
  }
}

// ============================================================================
// BILLS OVERLAY DIALOG
// ============================================================================

class _BillsOverlayDialog extends StatelessWidget {
  final CalendarDayModel day;

  const _BillsOverlayDialog({required this.day});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('d MMMM').format(
      DateTime(DateTime.now().year, DateTime.now().month, day.dayNumber),
    );

    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          color: Colors.black.withOpacity(0.3),
          child: Center(
            child: GestureDetector(
              onTap: () {}, // Prevent tap from closing dialog
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Bills cards
                    ...day.bills.map(
                      (bill) => Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 6,
                        ),
                        child: _BillCard(bill: bill, dateStr: dateStr),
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
}

class _BillCard extends StatefulWidget {
  final BillInfoModel bill;
  final String dateStr;

  const _BillCard({required this.bill, required this.dateStr});

  @override
  State<_BillCard> createState() => _BillCardState();
}

class _BillCardState extends State<_BillCard> {
  bool? _isPaid;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1E).withOpacity(0.85),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A2A2E),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              widget.bill.iconAsset,
                              width: 32,
                              height: 32,
                              colorFilter: const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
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
              // Yes/No Slider with transparent background
              Container(
                width: 42,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(
                    0xFFFCF3EC,
                  ).withOpacity(0.25), // More visible but still transparent
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Paid? text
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
                    // Not paid button (X)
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
                    // Paid button (checkmark)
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
    );
  }
}
