import 'package:flutter/material.dart';

// Components
import 'package:wetwo_app/Components/overlays/category_sheet.dart';
import 'package:wetwo_app/Components/cards/monthly_total_card.dart';
import 'package:wetwo_app/Components/charts/spending_chart.dart';
import 'package:wetwo_app/Components/overlays/transaction_filter_overlay.dart';

// Screens
import 'package:wetwo_app/Screens/category_expansion_screen.dart';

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
                  _buildDayView(),
                  _buildWeekView(),
                  _buildMonthView(),
                  _buildYearView(),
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

  void _onCategoryTap(CategoryBubbleData category) {
    // Mock subcategory data based on category
    final subcategories = _getSubcategoriesFor(category.title);

    showCategoryExpansionOverlay(
      context: context,
      categoryName: category.title,
      totalAmount: category.amount,
      categoryColor: category.color,
      subcategories: subcategories,
    );
  }

  List<SubcategoryItem> _getSubcategoriesFor(String categoryName) {
    switch (categoryName) {
      case 'Essential Spending':
      case 'Essentials':
        return [
          SubcategoryItem(
            name: 'Rent',
            icon: Icons.home_outlined,
            amount: 20000,
            percentage: 45,
          ),
          SubcategoryItem(
            name: 'Groceries',
            icon: Icons.grass_outlined,
            amount: 15000,
            percentage: 33,
          ),
          SubcategoryItem(
            name: 'Current Bill',
            icon: Icons.bolt_outlined,
            amount: 5000,
            percentage: 11,
          ),
          SubcategoryItem(
            name: 'Society Maintenance',
            icon: Icons.people_outline,
            amount: 5000,
            percentage: 11,
          ),
        ];

      case 'Food':
        return [
          SubcategoryItem(
            name: 'Restaurants',
            icon: Icons.restaurant_outlined,
            amount: 7500,
            percentage: 50,
          ),
          SubcategoryItem(
            name: 'Delivery',
            icon: Icons.delivery_dining_outlined,
            amount: 4500,
            percentage: 30,
          ),
          SubcategoryItem(
            name: 'Snacks',
            icon: Icons.fastfood_outlined,
            amount: 3000,
            percentage: 20,
          ),
        ];
      case 'Groceries':
        return [
          SubcategoryItem(
            name: 'Vegetables',
            icon: Icons.eco_outlined,
            amount: 5000,
            percentage: 32,
          ),
          SubcategoryItem(
            name: 'Dairy',
            icon: Icons.egg_outlined,
            amount: 4000,
            percentage: 26,
          ),
          SubcategoryItem(
            name: 'Staples',
            icon: Icons.grass_outlined,
            amount: 3500,
            percentage: 23,
          ),
          SubcategoryItem(
            name: 'Others',
            icon: Icons.shopping_basket_outlined,
            amount: 3000,
            percentage: 19,
          ),
        ];
      case 'Shopping':
        return [
          SubcategoryItem(
            name: 'Clothing',
            icon: Icons.checkroom_outlined,
            amount: 4000,
            percentage: 53,
          ),
          SubcategoryItem(
            name: 'Electronics',
            icon: Icons.devices_outlined,
            amount: 2500,
            percentage: 33,
          ),
          SubcategoryItem(
            name: 'Others',
            icon: Icons.shopping_bag_outlined,
            amount: 1000,
            percentage: 14,
          ),
        ];
      case 'Petrol':
        return [
          SubcategoryItem(
            name: 'Car Fuel',
            icon: Icons.local_gas_station_outlined,
            amount: 2000,
            percentage: 75,
          ),
          SubcategoryItem(
            name: 'Bike Fuel',
            icon: Icons.two_wheeler_outlined,
            amount: 670,
            percentage: 25,
          ),
        ];
      default:
        return [];
    }
  }

  Widget _buildDayView() {
    final bubbleData = [
      CategoryBubbleData(
        title: "Food",
        amount: 450,
        color: const Color(0xFF7F80E4),
        iconPath: "assets/pizza.svg",
      ),
      CategoryBubbleData(
        title: "Petrol",
        amount: 200,
        color: const Color(0xFF7E7E7E),
        iconPath: "assets/fuel.svg",
      ),
      CategoryBubbleData(
        title: "Essentials",
        amount: 1500,
        color: const Color(0xFFFF6134),
        iconPath: "assets/home.svg",
      ),
    ];
    return _buildPeriodView(
      title: "Daily Total",
      amount: "₹2,150",
      bubbleData: bubbleData,
      percent: "+2.1%",
      isPositive: true,
    );
  }

  Widget _buildWeekView() {
    final bubbleData = [
      CategoryBubbleData(
        title: "Food",
        amount: 3200,
        color: const Color(0xFF7F80E4),
        iconPath: "assets/pizza.svg",
      ),
      CategoryBubbleData(
        title: "Shopping",
        amount: 4500,
        color: const Color(0xFFF8BE00),
        iconPath: "assets/bag.svg",
      ),
      CategoryBubbleData(
        title: "Essentials",
        amount: 8500,
        color: const Color(0xFFFF6134),
        iconPath: "assets/home.svg",
      ),
      CategoryBubbleData(
        title: "Petrol",
        amount: 1200,
        color: const Color(0xFF7E7E7E),
        iconPath: "assets/fuel.svg",
      ),
    ];
    return _buildPeriodView(
      title: "Weekly Total",
      amount: "₹17,400",
      bubbleData: bubbleData,
      percent: "-1.2%",
      isPositive: false,
    );
  }

  Widget _buildMonthView() {
    final bubbleData = [
      CategoryBubbleData(
        title: "Essential Spending",
        amount: 45000,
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
    return _buildPeriodView(
      title: "Monthly Total",
      amount: "₹75,670",
      bubbleData: bubbleData,
      percent: "+4.8%",
      isPositive: true,
    );
  }

  Widget _buildYearView() {
    final bubbleData = [
      CategoryBubbleData(
        title: "Essentials",
        amount: 540000,
        color: const Color(0xFFFF6134),
        iconPath: "assets/home.svg",
      ),
      CategoryBubbleData(
        title: "Food",
        amount: 180000,
        color: const Color(0xFF7F80E4),
        iconPath: "assets/pizza.svg",
      ),
      CategoryBubbleData(
        title: "Groceries",
        amount: 186000,
        color: const Color(0xFF84B035),
        iconPath: "assets/cart.svg",
      ),
      CategoryBubbleData(
        title: "Shopping",
        amount: 90000,
        color: const Color(0xFFF8BE00),
        iconPath: "assets/bag.svg",
      ),
      CategoryBubbleData(
        title: "Petrol",
        amount: 32040,
        color: const Color(0xFF7E7E7E),
        iconPath: "assets/fuel.svg",
      ),
    ];
    return _buildPeriodView(
      title: "Yearly Total",
      amount: "₹10,28,040",
      bubbleData: bubbleData,
      percent: "+5.2%",
      isPositive: true,
    );
  }

  Widget _buildPeriodView({
    required String title,
    required String amount,
    required List<CategoryBubbleData> bubbleData,
    required String percent,
    required bool isPositive,
  }) {
    return SingleChildScrollView(
      physics: const ScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 100), // Increased scrollable area
      child: Column(
        children: [
          SizedBox(height: 75),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SpendingChartSection(
              items: bubbleData,
              onCategoryTap: _onCategoryTap,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: MonthlyTotalCard(
              title: title,
              amount: amount,
              showGraph: true,
              graphAssetPath: isPositive
                  ? 'assets/graph-up.svg'
                  : 'assets/graph-up.svg', // Assuming a generic graph for now
              arrowAssetPath: isPositive
                  ? 'assets/up-arrow-green.svg'
                  : 'assets/up-arrow-green.svg',
              percent: percent,
              percentageColor: isPositive ? Color(0xFF86AD33) : Colors.red,
            ),
          ),
          SizedBox(height: 20),
          CategorySheetSection(
            onCategoryTap: (name, amount, color) {
              final subcategories = _getSubcategoriesFor(name);
              showCategoryExpansionOverlay(
                context: context,
                categoryName: name,
                totalAmount: amount,
                categoryColor: color,
                subcategories: subcategories,
              );
            },
            onFilterTap: () {
              showTransactionFilterOverlay(
                context: context,
                onApplyFilter: (filters) {
                  // Handle filter application
                  debugPrint('Filters applied: $filters');
                },
                onClearFilter: () {
                  debugPrint('Filters cleared');
                },
              );
            },
          ),
          // White bottom space
          Container(height: 100, color: Colors.white),
        ],
      ),
    );
  }
}
