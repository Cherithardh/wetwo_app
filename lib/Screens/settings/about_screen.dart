import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // or Color(0xFF010101)
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // --- TOP BAR ---
              Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  left: 16,
                  right: 16,
                  bottom: 20,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF30303B),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.chevron_left,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    const Text(
                      "About WeTwo",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Helvetica Neue",
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // --- OPTIONS LIST ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF202027), // Dark Grey Card
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      // 1. Terms & Conditions
                      _buildRow(
                        context,
                        icon: Icons.description_outlined,
                        label: "Terms & Conditions",
                        onTap: () {
                          // TODO: Navigate to Terms Screen
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Terms & Conditions clicked"),
                            ),
                          );
                        },
                      ),

                      _buildDivider(),

                      // 2. Privacy Policy
                      _buildRow(
                        context,
                        icon: Icons
                            .privacy_tip_outlined, // or Icons.description_outlined
                        label: "Privacy Policy",
                        onTap: () {
                          // TODO: Navigate to Privacy Screen
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Privacy Policy clicked"),
                            ),
                          );
                        },
                      ),

                      _buildDivider(),

                      // 3. App Version
                      _buildRow(
                        context,
                        icon: Icons.info_outline,
                        label: "WeTwo Version",
                        trailingText: "v1.1.0", // Static version
                        onTap: null, // No action
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    String? trailingText,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque, // Ensures the whole row is clickable
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.white, size: 24),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            // Show either Version Text OR Chevron Arrow
            if (trailingText != null)
              Text(
                trailingText,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontFamily: "Geist",
                  fontSize: 14,
                ),
              )
            else
              const Icon(
                Icons.chevron_right,
                color: Color(0xFFFF6134),
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      height: 1,
      color: Colors.white.withOpacity(0.1),
    );
  }
}
