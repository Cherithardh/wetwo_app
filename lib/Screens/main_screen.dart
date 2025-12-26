import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwo_app/Screens/bills_screen.dart';
import 'package:wetwo_app/Screens/goals_screen.dart';
import 'package:wetwo_app/Screens/monthly_report_screen.dart';
import 'package:wetwo_app/Screens/transactions_screen.dart';
import 'package:wetwo_app/Screens/home_screen.dart';
import 'package:wetwo_app/Profile/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    GoalsScreen(),
    BillsScreen(),
    TransactionsScreen(),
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
        appBar: _selectedIndex == 0
            ? null
            : AppBar(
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
                        MaterialPageRoute(
                          builder: (_) => MonthlyReportScreen(),
                        ),
                      );
                    },
                    icon: SvgPicture.asset(
                      'assets/menu-button.svg',
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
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
                      colorFilter: ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreen(),
                      ),
                    ),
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
      width: 393,
      height: 88,
      margin: EdgeInsets.only(top: 16, left: 4),
      padding: EdgeInsets.only(bottom: 28, left: 16, right: 16),
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Pills container with nav items - takes full available width
          Expanded(
            child: Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF010101),
                borderRadius: BorderRadius.circular(40),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final availableWidth = constraints.maxWidth;
                  final selectedWidth = _getSelectedWidth(_getSelectedLabel());
                  final unselectedWidth = (availableWidth - selectedWidth) / 3;

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildNavItemDynamic(
                        asset: 'assets/home.svg',
                        index: 0,
                        label: "Home",
                        width: _selectedIndex == 0
                            ? selectedWidth
                            : unselectedWidth,
                      ),
                      _buildNavItemDynamic(
                        asset: 'assets/goals.svg',
                        index: 1,
                        label: "Goals",
                        width: _selectedIndex == 1
                            ? selectedWidth
                            : unselectedWidth,
                      ),
                      _buildNavItemDynamic(
                        asset: 'assets/bill.svg',
                        index: 2,
                        label: "Bills",
                        width: _selectedIndex == 2
                            ? selectedWidth
                            : unselectedWidth,
                      ),
                      _buildNavItemDynamic(
                        asset: 'assets/wallet.svg',
                        index: 3,
                        label: "Transactions",
                        width: _selectedIndex == 3
                            ? selectedWidth
                            : unselectedWidth,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 12),
          // FAB Button
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFF010101),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItemDynamic({
    required String asset,
    required int index,
    required String label,
    required double width,
  }) {
    final bool isSelected = _selectedIndex == index;
    final Color inactiveColor = Colors.grey;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: width,
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFCF3EC) : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: isSelected
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      asset,
                      width: 22,
                      height: 22,
                      colorFilter: const ColorFilter.mode(
                        Colors.black,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        label,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          fontFamily: "Geist",
                        ),
                        overflow: TextOverflow.clip,
                      ),
                    ),
                  ],
                )
              : SvgPicture.asset(
                  asset,
                  width: 22,
                  height: 22,
                  colorFilter: ColorFilter.mode(inactiveColor, BlendMode.srcIn),
                ),
        ),
      ),
    );
  }

  String _getSelectedLabel() {
    switch (_selectedIndex) {
      case 0:
        return "Home";
      case 1:
        return "Goals";
      case 2:
        return "Bills";
      case 3:
        return "Transactions";
      default:
        return "Home";
    }
  }

  double _getSelectedWidth(String label) {
    switch (label) {
      case "Home":
        return 95;
      case "Goals":
        return 100;
      case "Bills":
        return 90;
      case "Transactions":
        return 130;
      default:
        return 95;
    }
  }
}
