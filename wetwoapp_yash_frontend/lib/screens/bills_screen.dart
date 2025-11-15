import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wetwoapp_yash_frontend/blocs/bills/bills_bloc.dart';
import 'package:wetwoapp_yash_frontend/blocs/bills/bills_event.dart';
import 'package:wetwoapp_yash_frontend/blocs/bills/bills_state.dart';
import 'package:wetwoapp_yash_frontend/repositories/bills_repository.dart';
import 'package:wetwoapp_yash_frontend/widgets/calendar_grid.dart';
import 'package:wetwoapp_yash_frontend/widgets/total_bill_card.dart';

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

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BillsBloc(billsRepository: context.read<BillsRepository>())
            ..add(BillsScreenInitial(month: DateTime.now())),

      // 1. Removed SafeArea and Scaffold
      // The Column is now the root widget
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
                Center(
                  child: Text(
                    'Day View',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Center(
                  child: Text(
                    'Week View',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                _buildMonthView(),
                Center(
                  child: Text(
                    'Year View',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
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
                child: SingleChildScrollView(
                  physics: NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: CalendarGrid(
                            days: state.calendarDays,
                            offset: state.offset,
                          ),
                        ),
                      ),
                    ],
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
}
