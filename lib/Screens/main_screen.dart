import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Components
import 'package:wetwo_app/Components/bottom_nav_bar/bottom_nav_bar.dart';

// Screens
import 'package:wetwo_app/Screens/home screen flow/home_screen.dart';
import 'package:wetwo_app/Screens/goals_screen.dart';
import 'package:wetwo_app/Screens/bills_screen.dart';
import 'package:wetwo_app/Screens/transactions_screen.dart';
import 'package:wetwo_app/Screens/monthly_report_screen.dart';

// Other
import 'package:wetwo_app/Profile/profile_screen.dart';
import 'package:wetwo_app/constants/app_icons.dart';

/// MainScreen is the "Tab Shell" of the app.
/// It holds all main tab screens and displays the persistent bottom navigation bar.
/// Users navigate between Home, Goals, Bills, and Transactions tabs.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // ---------------------------------------------------------------------------
  // STATE
  // ---------------------------------------------------------------------------

  /// Current selected tab index (0=Home, 1=Goals, 2=Bills, 3=Transactions)
  int _selectedIndex = 0;

  /// Overlay for quick actions (shown on long-press of Add button)
  OverlayEntry? _quickActionsOverlay;

  /// Tracks finger position during Add button long-press
  Offset _dragPosition = Offset.zero;

  /// Key to locate the Add button for overlay positioning
  final GlobalKey _addButtonKey = GlobalKey();

  // ---------------------------------------------------------------------------
  // PAGE CONFIGURATION
  // ---------------------------------------------------------------------------

  /// The 4 main tab screens with unique keys for AnimatedSwitcher.
  static final List<Widget> _pages = <Widget>[
    const HomeScreen(key: ValueKey('home')),
    const GoalsScreen(key: ValueKey('goals')),
    const BillsScreen(key: ValueKey('bills')),
    const TransactionsScreen(key: ValueKey('transactions')),
  ];

  /// Titles for the AppBar (not used on Home screen which has custom header)
  static const List<String> _pageTitles = [
    'Home',
    'Goal Planning',
    'Bill Management',
    'Transactions',
  ];

  // ---------------------------------------------------------------------------
  // BUILD
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // Home screen has its own top bar, other tabs get an AppBar
      appBar: _selectedIndex == 0 ? null : _buildAppBar(),
      body: Stack(
        children: [
          // All pages stacked - opacity transitions for smooth switching
          // Keeps screens alive (no loading) while animating visibility
          ...List.generate(_pages.length, (index) {
            return IgnorePointer(
              ignoring: _selectedIndex != index,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeIn,
                opacity: _selectedIndex == index ? 1.0 : 0.0,
                child: _pages[index],
              ),
            );
          }),

          // Bottom Navigation Bar - always visible at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: BottomNavBar(
              selectedIndex: _selectedIndex,
              onItemTapped: _onTabTapped,
              onAddTapped: _onAddTapped,
              onAddLongPressStart: _onAddLongPressStart,
              onAddLongPressMoveUpdate: _onAddLongPressMoveUpdate,
              onAddLongPressEnd: _onAddLongPressEnd,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // APP BAR (for non-Home tabs)
  // ---------------------------------------------------------------------------

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.background,
      surfaceTintColor: AppColors.background,
      toolbarHeight: 70,
      title: Text(
        _pageTitles[_selectedIndex],
        style: AppTypography.heading1.copyWith(color: AppColors.primaryText),
      ),
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: _buildCircleIconButton(
          icon: AppIcons.hamburgerMenu,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MonthlyReportScreen()),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: _buildCircleIconButton(
            icon: AppIcons.user,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCircleIconButton({
    required String icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.lightNavyBlue,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.cloudWhite.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Center(
          child: SvgPicture.asset(
            icon,
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(
              AppColors.cloudWhite,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB NAVIGATION
  // ---------------------------------------------------------------------------

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // ---------------------------------------------------------------------------
  // ADD BUTTON ACTIONS
  // ---------------------------------------------------------------------------

  void _onAddTapped() {
    // TODO: Handle Add button tap (show add transaction/bill modal)
    debugPrint('Add button tapped on tab: ${_pageTitles[_selectedIndex]}');
  }

  void _onAddLongPressStart(LongPressStartDetails details) {
    _dragPosition = details.globalPosition;
    _showQuickActionsOverlay();
  }

  void _onAddLongPressMoveUpdate(LongPressMoveUpdateDetails details) {
    _dragPosition = details.globalPosition;
    _quickActionsOverlay?.markNeedsBuild();
  }

  void _onAddLongPressEnd(LongPressEndDetails details) {
    _handleQuickActionSelection(details.globalPosition);
    _hideQuickActionsOverlay();
  }

  // ---------------------------------------------------------------------------
  // QUICK ACTIONS OVERLAY
  // ---------------------------------------------------------------------------

  void _showQuickActionsOverlay() {
    _quickActionsOverlay = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Blurred background
          Positioned.fill(
            child: GestureDetector(
              onTap: _hideQuickActionsOverlay,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(color: Colors.black.withValues(alpha: 0.3)),
              ),
            ),
          ),
          // Quick action icons in 2x2 grid
          Positioned(
            bottom: 28,
            right: 16,
            child: Material(
              color: Colors.transparent,
              child: Builder(
                builder: (context) {
                  final hoveredIndex = _getHoveredIndex();
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Top row: Bills and Transactions
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildQuickActionIcon(
                            iconPath: 'assets/icons/ui/Bill Icon.svg',
                            isHovered: hoveredIndex == 0,
                          ),
                          const SizedBox(width: 16),
                          _buildQuickActionIcon(
                            iconPath: 'assets/icons/ui/Wallet Icon.svg',
                            isHovered: hoveredIndex == 1,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Bottom row: Goals and Plus
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildQuickActionIcon(
                            iconPath: 'assets/icons/ui/Trending up.svg',
                            isHovered: hoveredIndex == 2,
                          ),
                          const SizedBox(width: 16),
                          _buildQuickActionAddIcon(
                            isHovered: hoveredIndex == 3,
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

  Widget _buildQuickActionIcon({
    required String iconPath,
    required bool isHovered,
  }) {
    return AnimatedScale(
      scale: isHovered ? 1.2 : 1.0,
      duration: const Duration(milliseconds: 150),
      child: Container(
        width: 60,
        height: 60,
        decoration: const BoxDecoration(
          color: AppColors.darkGrey,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            iconPath,
            width: 28,
            height: 28,
            colorFilter: const ColorFilter.mode(
              AppColors.cloudWhite,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionAddIcon({required bool isHovered}) {
    return AnimatedScale(
      scale: isHovered ? 1.2 : 1.0,
      duration: const Duration(milliseconds: 150),
      child: Container(
        width: 60,
        height: 60,
        decoration: const BoxDecoration(
          color: AppColors.onyx,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            'assets/icons/actions/Add_light.svg',
            width: 32,
            height: 32,
          ),
        ),
      ),
    );
  }

  int _getHoveredIndex() {
    // Calculate which quadrant the finger is in
    // This is simplified - in production you'd use actual button positions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final dx = _dragPosition.dx;
    final dy = _dragPosition.dy;

    // Approximate bounds for the 2x2 grid (bottom-right corner)
    final gridRight = screenWidth - 16;
    final gridBottom = screenHeight - 28;
    final centerX = gridRight - 68; // (60 + 16 + 60) / 2
    final centerY = gridBottom - 68;

    if (dx < centerX && dy < centerY) {
      return 0; // Bills (top-left)
    } else if (dx >= centerX && dy < centerY) {
      return 1; // Transactions (top-right)
    } else if (dx < centerX && dy >= centerY) {
      return 2; // Goals (bottom-left)
    } else {
      return 3; // Add (bottom-right)
    }
  }

  void _handleQuickActionSelection(Offset position) {
    final hoveredIndex = _getHoveredIndex();

    switch (hoveredIndex) {
      case 0:
        setState(() => _selectedIndex = 2); // Bills
        break;
      case 1:
        setState(() => _selectedIndex = 3); // Transactions
        break;
      case 2:
        setState(() => _selectedIndex = 1); // Goals
        break;
      case 3:
        // Add button - do nothing, just close
        break;
    }
  }
}
