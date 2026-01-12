import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwo_app/Screens/bills_screen.dart';
import 'package:wetwo_app/Screens/goals_screen.dart';
import 'package:wetwo_app/Screens/monthly_report_screen.dart';
import 'package:wetwo_app/Screens/transactions_screen.dart';
import 'package:wetwo_app/Screens/home_screen.dart';
import 'package:wetwo_app/Profile/profile_screen.dart';
import 'package:wetwo_app/constants/app_icons.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  OverlayEntry? _quickActionsOverlay;
  Offset _dragPosition = Offset.zero;
  final GlobalKey _fabKey = GlobalKey();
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
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF30303B),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => MonthlyReportScreen(),
                          ),
                        );
                      },
                      icon: SvgPicture.asset(
                        AppIcons.hamburgerMenu,
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ),
                actions: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF30303B),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        AppIcons.user,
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
                      padding: EdgeInsets.zero,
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

  double _getNavBarWidth() {
    switch (_selectedIndex) {
      case 0: // Home
        return 269;
      case 1: // Goals
        return 269;
      case 2: // Bills
        return 263;
      case 3: // Transactions
        return 302;
      default:
        return 269;
    }
  }

  Widget _buildCustomNavigationBar() {
    return SizedBox(
      height: 88,
      child: Stack(
        children: [
          // Gradient blur background - minimal blur starting from lower middle
          Positioned.fill(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        Colors.black,
                      ],
                      stops: [0.0, 0.65, 1.0],
                    ).createShader(bounds);
                  },
                  blendMode: BlendMode.dstIn,
                  child: Container(color: Colors.white.withValues(alpha: 0.03)),
                ),
              ),
            ),
          ),
          // Navigation bar content
          Positioned(
            left: 12,
            right: 12,
            bottom: 28,
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Calculate max width for nav bar (total width - add button - gap)
                final double gap = (_selectedIndex == 0 || _selectedIndex == 3)
                    ? 1.0
                    : 0.0;
                final double maxNavBarWidth = constraints.maxWidth - 60 - gap;
                final double navBarWidth = _getNavBarWidth().clamp(
                  0.0,
                  maxNavBarWidth,
                );

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Nav bar pill container
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      width: navBarWidth,
                      height: 60,
                      padding: const EdgeInsets.only(
                        top: 4,
                        right: 5,
                        bottom: 4,
                        left: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF010101),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildNavItem(
                            asset: AppIcons.home,
                            index: 0,
                            label: "Home",
                            width: 91,
                          ),
                          _buildNavItem(
                            asset: AppIcons.goalIcon,
                            index: 1,
                            label: "Goals",
                            width: 91,
                          ),
                          _buildNavItem(
                            asset: AppIcons.receipt,
                            index: 2,
                            label: "Bills",
                            width: 85,
                          ),
                          _buildNavItem(
                            asset: AppIcons.wallet,
                            index: 3,
                            label: "Transactions",
                            width: 128,
                          ),
                        ],
                      ),
                    ),
                    if (_selectedIndex == 0 || _selectedIndex == 3)
                      const SizedBox(width: 1),
                    // Add button
                    GestureDetector(
                      key: _fabKey,
                      onTap: () {},
                      onLongPressStart: (details) {
                        _dragPosition = details.globalPosition;
                        _showQuickActionsOverlay(context);
                      },
                      onLongPressMoveUpdate: (details) {
                        _dragPosition = details.globalPosition;
                        _quickActionsOverlay?.markNeedsBuild();
                      },
                      onLongPressEnd: (details) {
                        _handleQuickActionSelection(details.globalPosition);
                        _hideQuickActionsOverlay();
                      },
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: const BoxDecoration(
                          color: Color(0xFF010101),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/add-button.svg',
                            width: 32,
                            height: 32,
                            colorFilter: const ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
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
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
        width: isSelected ? width : 48,
        height: 52,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 12 : 0,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFCF3EC) : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: isSelected
            ? Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildIcon(asset, 20, Colors.black),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        fontFamily: "Geist",
                        height: 1.0,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              )
            : Center(child: _buildIcon(asset, 22, inactiveColor)),
      ),
    );
  }

  Widget _buildIcon(String asset, double size, Color color) {
    if (asset.endsWith('.svg')) {
      return SvgPicture.asset(
        asset,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    } else {
      return Image.asset(asset, width: size, height: size, color: color);
    }
  }

  void _handleQuickActionSelection(Offset globalPosition) {
    // Get the FAB position to calculate overlay bounds
    final RenderBox? fabBox =
        _fabKey.currentContext?.findRenderObject() as RenderBox?;
    if (fabBox == null) return;

    final fabPosition = fabBox.localToGlobal(Offset.zero);
    // The overlay is positioned above the FAB with a 2x2 grid
    // Grid size: 180x180, positioned at bottom-right corner near FAB
    final overlayLeft = fabPosition.dx - 120; // 180 - 60 (FAB width)
    final overlayTop = fabPosition.dy - 100; // Above the FAB

    final dx = globalPosition.dx;
    final dy = globalPosition.dy;

    // Check which quadrant the finger is in
    final centerX = overlayLeft + 90;
    final centerY = overlayTop + 45;

    if (dx < centerX && dy < centerY) {
      // Top-left: Bills
      setState(() => _selectedIndex = 2);
    } else if (dx >= centerX && dy < centerY) {
      // Top-right: Transactions (wallet)
      setState(() => _selectedIndex = 3);
    } else if (dx < centerX && dy >= centerY) {
      // Bottom-left: Goals
      setState(() => _selectedIndex = 1);
    }
    // Bottom-right is Plus - do nothing (just close)
  }

  // Returns which icon is being hovered: 0=Bills, 1=Wallet, 2=Goals, 3=Plus, -1=none
  int _getHoveredIndex() {
    final RenderBox? fabBox =
        _fabKey.currentContext?.findRenderObject() as RenderBox?;
    if (fabBox == null) return -1;

    final fabPosition = fabBox.localToGlobal(Offset.zero);
    // Calculate overlay bounds - 2x2 grid of 60px icons with 16px gap
    // Total: 136px wide (60+16+60), positioned at bottom-right
    final overlayRight = fabPosition.dx + 60; // Right edge of FAB
    final overlayBottom = fabPosition.dy + 60; // Bottom of FAB

    final dx = _dragPosition.dx;
    final dy = _dragPosition.dy;

    // Icon bounds (each 60px, gap 16px)
    // Right column: overlayRight - 60 to overlayRight
    // Left column: overlayRight - 136 to overlayRight - 76
    // Bottom row: overlayBottom - 60 to overlayBottom
    // Top row: overlayBottom - 136 to overlayBottom - 76

    final rightColStart = overlayRight - 60;
    final leftColStart = overlayRight - 136;
    final leftColEnd = overlayRight - 76;
    final bottomRowStart = overlayBottom - 60;
    final topRowStart = overlayBottom - 136;
    final topRowEnd = overlayBottom - 76;

    // Check Bills (top-left)
    if (dx >= leftColStart &&
        dx <= leftColEnd &&
        dy >= topRowStart &&
        dy <= topRowEnd) {
      return 0;
    }
    // Check Wallet (top-right)
    if (dx >= rightColStart &&
        dx <= overlayRight &&
        dy >= topRowStart &&
        dy <= topRowEnd) {
      return 1;
    }
    // Check Goals (bottom-left)
    if (dx >= leftColStart &&
        dx <= leftColEnd &&
        dy >= bottomRowStart &&
        dy <= overlayBottom) {
      return 2;
    }
    // Check Plus (bottom-right)
    if (dx >= rightColStart &&
        dx <= overlayRight &&
        dy >= bottomRowStart &&
        dy <= overlayBottom) {
      return 3;
    }
    return -1;
  }

  void _showQuickActionsOverlay(BuildContext context) {
    _quickActionsOverlay = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Blurred background
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(color: Colors.black.withValues(alpha: 0.3)),
            ),
          ),
          // Quick action buttons in 2x2 grid
          Positioned(
            bottom: 28,
            right: 8,
            child: Material(
              color: Colors.transparent,
              child: Builder(
                builder: (context) {
                  final hoveredIndex = _getHoveredIndex();
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Top row: Bills and Wallet
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildQuickActionIconWithHover(
                            Icons.receipt_long_outlined,
                            isHovered: hoveredIndex == 0,
                          ),
                          const SizedBox(width: 16),
                          _buildQuickActionIconWithHover(
                            Icons.account_balance_wallet_outlined,
                            isHovered: hoveredIndex == 1,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Bottom row: Goals and Plus
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildQuickActionIconWithHover(
                            Icons.trending_up,
                            isHovered: hoveredIndex == 2,
                          ),
                          const SizedBox(width: 16),
                          Transform.scale(
                            scale: hoveredIndex == 3 ? 1.2 : 1.0,
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: const BoxDecoration(
                                color: Color(0xFF010101),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
    Overlay.of(context).insert(_quickActionsOverlay!);
  }

  void _hideQuickActionsOverlay() {
    _quickActionsOverlay?.remove();
    _quickActionsOverlay = null;
  }

  Widget _buildQuickActionIconWithHover(
    IconData icon, {
    required bool isHovered,
  }) {
    return Transform.scale(
      scale: isHovered ? 1.2 : 1.0,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFF3A3A3E),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }
}
