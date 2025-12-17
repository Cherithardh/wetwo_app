import 'package:flutter/material.dart';
import 'package:wetwo_app/Components/category_sheet.dart';
import 'package:wetwo_app/Components/monthly_total_card.dart';
import 'package:wetwo_app/Components/spending_chart.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen>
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
    return Scaffold(
      body: SafeArea(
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
    final bubbleData = [
      CategoryBubbleData(
        title: "Essential Spending",
        amount: 35000,
        color: const Color(0xFFFF6134),
        iconPath: "assets/home.svg",
      ),
      CategoryBubbleData(
        title: "Food",
        amount: 15000,
        color: const Color(0xFF7F80E4),
        iconPath: "assets/pizza.svg",
      ),
      CategoryBubbleData(
        title: "Groceries",
        amount: 15500,
        color: const Color(0xFF84B035),
        iconPath: "assets/cart.svg",
      ),
      CategoryBubbleData(
        title: "Shopping",
        amount: 7500,
        color: const Color(0xFFF8BE00),
        iconPath: "assets/bag.svg",
      ),
      CategoryBubbleData(
        title: "Petrol",
        amount: 2670,
        color: const Color(0xFF7E7E7E),
        iconPath: "assets/fuel.svg",
      ),
    ];
    return SingleChildScrollView(
      physics: const ScrollPhysics(),
      child: Column(
        children: [
          SizedBox(height: 75),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SpendingChartSection(items: bubbleData),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: MonthlyTotalCard(
              title: "Monthly Total",
              amount: "₹75,670",
              showGraph: true,
              graphAssetPath: 'assets/graph-up.svg',
              arrowAssetPath: 'assets/up-arrow-green.svg',
              percent: "+4.8%",
              percentageColor: Color(0xFF86AD33),
            ),
          ),
          SizedBox(height: 20),
          const CategorySheetSection(),
        ],
      ),
    );
  }
}
