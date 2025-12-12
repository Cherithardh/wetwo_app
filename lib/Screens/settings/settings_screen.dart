import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../onboarding/screen_1.dart';

// --- IMPORTS FOR ALL SUB-SCREENS ---
import 'personal_info_screen.dart';
import 'security_screen.dart';
import 'partner_permissions_screen.dart';
import 'manage_budgets_screen.dart';
import 'manage_categories_screen.dart';
import 'widgets/rate_us_dialog.dart';
import 'about_screen.dart'; // NEW IMPORT

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await Supabase.instance.client.auth.signOut();
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const OnboardingScreen1()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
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
                      "Settings",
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

              // --- SECTIONS ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // 1. Account Section
                    _buildSectionHeader("Account"),
                    _buildSettingsGroup([
                      _buildOption(
                        icon: Icons.person_outline,
                        label: "Personal Information",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PersonalInfoScreen(),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        icon: Icons.shield_outlined,
                        label: "Security",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SecurityScreen(),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        icon: Icons.supervised_user_circle_outlined,
                        label: "Partner Permissions",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const PartnerPermissionsScreen(),
                            ),
                          );
                        },
                        isLast: true,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // 2. App Preferences
                    _buildSectionHeader("App Preferences"),
                    _buildSettingsGroup([
                      _buildOption(
                        icon: Icons.notifications_none_outlined,
                        label: "Notifications",
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Notifications coming soon!"),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        icon: Icons.account_balance_wallet_outlined,
                        label: "Manage Budgets",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ManageBudgetsScreen(),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        icon: Icons.category_outlined,
                        label: "Manage Categories",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ManageCategoriesScreen(),
                            ),
                          );
                        },
                        isLast: true,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // 3. Support & About
                    _buildSectionHeader("Support & About"),
                    _buildSettingsGroup([
                      _buildOption(
                        icon: Icons.help_outline,
                        label: "Help Center",
                        onTap: () {},
                      ),
                      _buildOption(
                        icon: Icons.mail_outline,
                        label: "Give Feedback",
                        onTap: () {},
                      ),
                      _buildOption(
                        icon: Icons.star_border,
                        label: "Rate Us",
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => const RateUsDialog(),
                          );
                        },
                      ),
                      // LINKED TO ABOUT SCREEN
                      _buildOption(
                        icon: Icons.info_outline,
                        label: "About WeTwo",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AboutScreen(),
                            ),
                          );
                        },
                        isLast: true,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // 4. Logout Button
                    GestureDetector(
                      onTap: () => _logout(context),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E20),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.logout,
                                  color: Color(0xFFFF6134),
                                  size: 24,
                                ),
                                const SizedBox(width: 16),
                                const Text(
                                  "Log Out",
                                  style: TextStyle(
                                    color: Color(0xFFFF6134),
                                    fontFamily: "Geist",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: Color(0xFFFF6134),
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 10, left: 12),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white.withOpacity(0.5),
          fontFamily: "Geist",
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.32,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
      child: Column(children: children),
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: isLast ? 0 : 16),
        child: Column(
          children: [
            Row(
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
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFFFF6134),
                  size: 20,
                ),
              ],
            ),
            if (!isLast)
              Container(
                margin: const EdgeInsets.only(top: 12),
                height: 1,
                color: Colors.white.withOpacity(0.1),
              ),
          ],
        ),
      ),
    );
  }
}
