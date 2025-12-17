import 'package:flutter/material.dart';
import '../../Design System/colors.dart';

class MenuScreen extends StatelessWidget {
  final VoidCallback onMenuItemClicked;

  const MenuScreen({super.key, required this.onMenuItemClicked});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 24.0, top: 40, bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section in Menu
              const CircleAvatar(
                radius: 30,
                backgroundColor: AppColors.turkishOrange,
                child: Icon(Icons.person, color: Colors.white, size: 30),
              ),
              const SizedBox(height: 16),
              const Text(
                "Hello, Arjun!",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Helvetica Neue",
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 50),

              // Menu Options
              _buildMenuItem(Icons.home_filled, "Home", true),
              _buildMenuItem(Icons.account_balance_wallet, "Budgets", false),
              _buildMenuItem(Icons.category, "Categories", false),
              _buildMenuItem(Icons.settings, "Settings", false),

              const Spacer(),

              // Logout
              _buildMenuItem(Icons.logout, "Log Out", false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, bool isActive) {
    return GestureDetector(
      onTap: onMenuItemClicked, // Closes drawer when clicked
      child: Padding(
        padding: const EdgeInsets.only(bottom: 32.0),
        child: Row(
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.turkishOrange : Colors.white54,
              size: 26,
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                color: isActive ? Colors.white : Colors.white54,
                fontFamily: "Geist",
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
