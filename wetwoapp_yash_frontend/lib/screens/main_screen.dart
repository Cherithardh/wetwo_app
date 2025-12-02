import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwoapp_yash_frontend/screens/bills_screen.dart';
import 'package:wetwoapp_yash_frontend/screens/goals_screen.dart';
import 'package:wetwoapp_yash_frontend/screens/monthly_report_screen.dart';
import 'package:wetwoapp_yash_frontend/screens/transactions_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 1;
  static const List<Widget> _pages = <Widget>[
    Center(
      child: Text('Home Page', style: TextStyle(color: Colors.white)),
    ),
    GoalsScreen(),
    BillsScreen(),
    TransactionsScreen()
  ];

  static const List<String> _pageTitles = [
    'Home',
    'Goal Planning',
    'Bill Management',
    'Transactions',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Scaffold(
        backgroundColor: Color(0xFF010101),
        appBar: AppBar(
          actionsPadding: EdgeInsets.only(right: 16),
          title: Text(
            _pageTitles[_selectedIndex],
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
          backgroundColor: Color(0xFF010101),
          leading: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: IconButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => MonthlyReportScreen()),
                );
              },
              icon: SvgPicture.asset(
                'assets/menu-button.svg',
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
              padding: EdgeInsets.all(8),
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFF2F2F39),
                shape: const CircleBorder(),
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: SvgPicture.asset(
                'assets/user-button.svg',
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
              onPressed: () {},
              padding: EdgeInsets.all(8),
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFF2F2F39),
                shape: const CircleBorder(),
              ),
            ),
          ],
          toolbarHeight: 70,
          surfaceTintColor: Color(0xFF010101),
        ),
        body: Stack(
          children: [
            IndexedStack(index: _selectedIndex, children: _pages),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _buildCustomNavigationBar(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomNavigationBar() {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom + 12,
        top: 12,
        left: 16,
        right: 16,
      ),
      color: Colors.transparent,
      child: Row(
        children: [
          Expanded(
            flex: _selectedIndex == 3 ? 13 : 12,
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFF010101),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 8, left: 14.5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _buildNavItem(
                      asset: 'assets/home.svg',
                      index: 0,
                      label: "Home",
                    ),
                    _buildNavItem(
                      asset: 'assets/goals.svg',
                      index: 1,
                      label: "Goals",
                    ),
                    _buildNavItem(
                      asset: 'assets/bill.svg',
                      index: 2,
                      label: "Bills",
                    ),
                    _buildNavItem(
                      asset: 'assets/wallet.svg',
                      index: 3,
                      label: "Transactions",
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: _selectedIndex == 3 ? 3 : 4,
            child: Center(
              child: FloatingActionButton(
                onPressed: () => {},
                backgroundColor: const Color(0xFF010101),
                shape: const CircleBorder(),
                elevation: 0, // No shadow
                child: SvgPicture.asset(
                  'assets/add-button.svg',
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required String asset,
    required int index,
    String? label,
  }) {
    final bool isSelected = _selectedIndex == index;
    final Color activeColor = Color(0xFFFCF3EC);
    final Color inactiveColor = Colors.grey;
    final bool showLabel = isSelected && label != null;
    final bool isTransaction = label == "Transactions";
    return InkWell(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 50,
        width: showLabel ? (isTransaction ? 120 : 92) : 50,
        padding: const EdgeInsets.symmetric(horizontal: 13.0),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              asset,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                isSelected ? Colors.black : inactiveColor,
                BlendMode.srcIn,
              ),
            ),
            if (showLabel)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: isSelected ? Colors.black : activeColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
