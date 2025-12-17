import 'package:flutter/material.dart';
import '../Design System/colors.dart';
import 'menu/menu_screen.dart';
// import 'home/home_screen.dart'; // IMPORT YOUR EXISTING HOME SCREEN HERE

class MainContainerScreen extends StatefulWidget {
  const MainContainerScreen({super.key});

  @override
  State<MainContainerScreen> createState() => _MainContainerScreenState();
}

class _MainContainerScreenState extends State<MainContainerScreen>
    with SingleTickerProviderStateMixin {
  // State to control the drawer
  bool _isDrawerOpen = false;

  // Animation Constants
  final double _xOffset = 230; // How far it slides right
  final double _yOffset = 150; // How far it slides down (optional 3D effect)
  final double _scaleFactor = 0.85; // How much it shrinks

  void _toggleDrawer() {
    setState(() {
      _isDrawerOpen = !_isDrawerOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx, // Background behind everything
      body: Stack(
        children: [
          // ---------------------------------------------
          // LAYER 1: THE MENU (Bottom Layer)
          // ---------------------------------------------
          MenuScreen(onMenuItemClicked: _toggleDrawer),

          // ---------------------------------------------
          // LAYER 2: THE HOME SCREEN (Top Layer - Animated)
          // ---------------------------------------------
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(
              _isDrawerOpen ? _xOffset : 0,
              _isDrawerOpen ? _yOffset * 0.5 : 0, // Optional vertical shift
              0,
            )..scale(_isDrawerOpen ? _scaleFactor : 1.0),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(
                _isDrawerOpen ? 40 : 0,
              ), // Rounds corners when open
              boxShadow: [
                if (_isDrawerOpen)
                  BoxShadow(
                    color: Colors.white.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(-5, 0),
                  ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(_isDrawerOpen ? 40 : 0),
              // THIS IS WHERE YOUR EXISTING HOME SCREEN GOES
              // Pass the toggle function so the menu button inside Home can work
              child: TempHomeScreen(onMenuClick: _toggleDrawer),
            ),
          ),

          // ---------------------------------------------
          // LAYER 3: TAP TO CLOSE AREA (Optional)
          // ---------------------------------------------
          // If the drawer is open, clicking the exposed Home Screen area closes it
          if (_isDrawerOpen)
            Positioned.fill(
              child: GestureDetector(
                onTap: _toggleDrawer,
                child: Container(color: Colors.transparent),
              ),
            ),
        ],
      ),
    );
  }
}

// ==========================================================
// MOCK HOME SCREEN (Replace this with your actual HomeScreen)
// ==========================================================
class TempHomeScreen extends StatelessWidget {
  final VoidCallback onMenuClick;
  const TempHomeScreen({super.key, required this.onMenuClick});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Or your app's background
      body: SafeArea(
        child: Column(
          children: [
            // Header with Menu Button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: onMenuClick, // Triggers the slide animation
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.menu, color: Colors.white),
                    ),
                  ),
                  const Text(
                    "Home",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 40), // Balance
                ],
              ),
            ),

            const Spacer(),
            const Center(child: Text("Your Dashboard Content Here")),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
