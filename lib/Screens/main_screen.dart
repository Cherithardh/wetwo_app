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
      builder: (context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutBack,
        builder: (context, animValue, child) {
          return Stack(
            children: [
              // Dimmed background overlay (darker - 80% opacity)
              Positioned.fill(
                child: GestureDetector(
                  onTap: _hideQuickActionsOverlay,
                  child: AnimatedOpacity(
                    opacity: animValue * 0.8,
                    duration: Duration.zero,
                    child: Container(color: AppColors.onyx),
                  ),
                ),
              ),
              // Icon positions around Add button (60x60 at right:16, bottom:28)
              // Add button center: (screenWidth - 46, screenHeight - 58)

              // Wallet icon - directly ABOVE Add button (16px gap)
              Positioned(
                bottom: 28 + 60 + 16, // Add bottom + Add height + gap
                right:
                    16 + 5, // Aligned with Add button (offset for 50px vs 60px)
                child: Transform.scale(
                  scale: animValue,
                  alignment: Alignment.bottomCenter,
                  child: Builder(
                    builder: (context) => _buildQuickActionIcon(
                      iconPath: 'assets/icons/ui/Wallet Icon.svg',
                      isHovered: _getHoveredIndex() == 0,
                    ),
                  ),
                ),
              ),

              // Trending icon - directly LEFT of Add button (16px gap)
              Positioned(
                bottom:
                    28 + 5, // Aligned with Add button (offset for 50px vs 60px)
                right: 16 + 60 + 16, // Add right + Add width + gap
                child: Transform.scale(
                  scale: animValue,
                  alignment: Alignment.centerRight,
                  child: Builder(
                    builder: (context) => _buildQuickActionIcon(
                      iconPath: 'assets/icons/ui/Trending up.svg',
                      isHovered: _getHoveredIndex() == 1,
                    ),
                  ),
                ),
              ),

              // Bills icon - DIAGONAL (top-left) of Add button
              Positioned(
                bottom: 28 + 60 + 16, // Same Y as Wallet
                right: 16 + 60 + 16, // Same X as Trending
                child: Transform.scale(
                  scale: animValue,
                  alignment: Alignment.bottomRight,
                  child: Builder(
                    builder: (context) => _buildQuickActionIcon(
                      iconPath: 'assets/icons/ui/Bill Icon.svg',
                      isHovered: _getHoveredIndex() == 2,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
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
      scale: isHovered ? 1.15 : 1.0,
      duration: const Duration(milliseconds: 150),
      child: Container(
        width: 50, // Figma: 50px
        height: 50, // Figma: 50px
        decoration: const BoxDecoration(
          color: AppColors.darkGrey, // Dark Grey from Design System
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            iconPath,
            width: 23.5, // Figma: 23.529px
            height: 23.5,
            colorFilter: const ColorFilter.mode(
              AppColors.cloudWhite,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }

  int _getHoveredIndex() {
    // Calculate which icon the finger is over
    // Icon positions relative to Add button (60x60 at right:16, bottom:28)
    // Layout: Wallet (above), Trending (left), Bills (diagonal top-left)
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final dx = _dragPosition.dx;
    final dy = _dragPosition.dy;

    // Add button position
    final addButtonCenterX = screenWidth - 16 - 30;
    final addButtonCenterY = screenHeight - 28 - 30;

    // Icon centers (50px icons, 16px gap from Add button)
    // Wallet: directly above Add
    final walletCenterX = addButtonCenterX;
    final walletCenterY = addButtonCenterY - 60 - 16 - 25; // above Add

    // Trending: directly left of Add
    final trendingCenterX = addButtonCenterX - 60 - 16 - 25;
    final trendingCenterY = addButtonCenterY;

    // Bills: diagonal (top-left of Add)
    final billsCenterX = trendingCenterX;
    final billsCenterY = walletCenterY;

    const threshold = 50;

    // Check distance from each icon
    final distToWallet =
        (dx - walletCenterX).abs() + (dy - walletCenterY).abs();
    final distToTrending =
        (dx - trendingCenterX).abs() + (dy - trendingCenterY).abs();
    final distToBills = (dx - billsCenterX).abs() + (dy - billsCenterY).abs();

    if (distToWallet < threshold) return 0; // Wallet
    if (distToTrending < threshold) return 1; // Trending
    if (distToBills < threshold) return 2; // Bills

    return -1; // No hover
  }

  void _handleQuickActionSelection(Offset position) {
    final hoveredIndex = _getHoveredIndex();

    switch (hoveredIndex) {
      case 0:
        setState(() => _selectedIndex = 3); // Transactions (Wallet)
        break;
      case 1:
        setState(() => _selectedIndex = 1); // Goals (Trending)
        break;
      case 2:
        setState(() => _selectedIndex = 2); // Bills
        break;
      default:
        // No selection
        break;
    }
  }
}
